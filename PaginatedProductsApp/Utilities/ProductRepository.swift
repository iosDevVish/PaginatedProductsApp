//
//  ProductRepository.swift
//  PaginatedProductsApp
//
//  Created by Vishal on 14/01/26.
//

import Foundation

enum DataSource {
    case network
    case cache
}

final class ProductRepository {

    private let api: APIServiceProtocol
    private let cacheURL: URL

    init(api: APIServiceProtocol = APIService()) {
        self.api = api
        self.cacheURL = FileManager.default
            .temporaryDirectory
            .appendingPathComponent("product_cache.json")
    }

    func fetchProducts(page: Int) async throws -> (products: [product], source: DataSource) {

        if !NetworkMonitor.shared.isConnected {
            let cached = try loadFromCache()
            return (cached, .cache)
        }

        let response = try await api.fetchProducts(page: page, limit: 5)

        let updatedCache = mergeWithCache(newProducts: response.data)
        saveToCache(updatedCache)

        return (response.data, .network)
    }

    // MARK: - Cache helpers

    private func mergeWithCache(newProducts: [product]) -> [product] {
        let existing = (try? loadFromCache()) ?? []

        let existingIDs = Set(existing.map { $0.id })
        let uniqueNew = newProducts.filter { !existingIDs.contains($0.id) }

        return existing + uniqueNew
    }

    private func saveToCache(_ products: [product]) {
        guard let data = try? JSONEncoder().encode(products) else { return }
        try? data.write(to: cacheURL)
    }

    private func loadFromCache() throws -> [product] {
        let data = try Data(contentsOf: cacheURL)
        return try JSONDecoder().decode([product].self, from: data)
    }
}
