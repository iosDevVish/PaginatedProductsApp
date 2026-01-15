//
//  ApiService.swift
//  PaginatedProductsApp
//
//  Created by Vishal on 14/01/26.
//

import Foundation

enum ListState {
    case loading
    case loaded
    case empty
    case offline
    case error(String)
}

protocol APIServiceProtocol {
    func fetchProducts(page: Int, limit: Int) async throws -> ListModel
}

final class APIService: APIServiceProtocol {

    private let baseURL = URL(string: "https://fakeapi.net/products?page=0&limit=10&category=electronics")!

    func fetchProducts(page: Int, limit: Int = 20) async throws -> ListModel {

        var components = URLComponents(url: baseURL, resolvingAgainstBaseURL: false)!
        components.queryItems = [
            URLQueryItem(name: "page", value: "\(page)"),
            URLQueryItem(name: "limit", value: "\(limit)")
        ]

        let (data, response) = try await URLSession.shared.data(from: components.url!)

        guard let http = response as? HTTPURLResponse,
              (200...299).contains(http.statusCode) else {
            throw URLError(.badServerResponse)
        }

        return try JSONDecoder().decode(ListModel.self, from: data)
    }
}
