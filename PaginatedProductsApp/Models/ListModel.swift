//
//  ListModel.swift
//  PaginatedProductsApp
//
//  Created by Vishal on 14/01/26.
//

import Foundation

struct ListModel: Codable {
    let data: [product]
    let pagination: Pagination
}

struct product: Codable {
    let id: Int
    let title: String
    let price: Double
    let description, category, brand: String
    let stock: Int
    let image: String
    let specs: Specs
    let rating: Rating
}

// MARK: - Rating
struct Rating: Codable {
    let rate: Double
    let count: Int
}

// MARK: - Specs
struct Specs: Codable {
    let color, weight, storage, battery: String?
    let waterproof: Bool?
    let screen, ram, connection, capacity: String?
    let output: String?
}

struct Pagination: Codable {
    let page, limit, total: Int
}
