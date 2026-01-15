//
//  ProductListViewModel.swift
//  PaginatedProductsApp
//
//  Created by Vishal on 14/01/26.
//

import Foundation

final class ProductListViewModel {
    
    private let repository = ProductRepository()
    
    private(set) var products: [product] = []
    
    private var page = 1
    private var isFetching = false
    private var hasMore = true
    private var isUsingCache = false
    
    var onStateChange: ((ListState) -> Void)?
    
    func loadInitial() {
        products.removeAll()
        page = 1
        hasMore = true
        isUsingCache = false
        fetch()
    }
    
    func fetchNextPageIfNeeded(index: Int) {
        guard index == products.count - 1,
              !isFetching,
              hasMore,
              !isUsingCache else { return }
        fetch()
    }
    
    private func fetch() {
        isFetching = true
        notify(.loading)
        
        Task {
            do {
                let result = try await repository.fetchProducts(page: page)
                
                switch result.source {
                    
                case .cache:
                    isUsingCache = true
                    hasMore = false
                    products = result.products
                    notify(products.isEmpty ? .empty : .loaded)
                    
                case .network:
                    if result.products.isEmpty {
                        hasMore = false
                        notify(products.isEmpty ? .empty : .loaded)
                        return
                    }
                    
                    page += 1
                    products.append(contentsOf: result.products)
                    notify(.loaded)
                }
                
            } catch {
                notify(.error("Failed to load products"))
            }
            
            isFetching = false
        }
    }
    
    private func notify(_ state: ListState) {
        DispatchQueue.main.async { [weak self] in
            self?.onStateChange?(state)
        }
    }
}
