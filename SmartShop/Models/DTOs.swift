//
//  DTOs.swift
//  SmartShop
//
//  Created by Edwin Cardenas on 9/10/26.
//

import Foundation

protocol GenericServerResponse {
    var success: Bool { get }
    var message: String { get }
}

struct ErrorResponse: GenericServerResponse, Codable {
    let success: Bool
    let message: String
}

struct RegisterResponse: GenericServerResponse, Codable {
    let success: Bool
    let message: String
}

struct LoginResponse: GenericServerResponse, Codable {
    let success: Bool
    let message: String
    let userId: Int
    let username: String
    let token: String
}

struct Product: Codable, Identifiable {
    var id: Int?
    let name: String
    let description: String
    let price: Double
    let photoUrl: URL?
    let userId: Int

    enum CodingKeys: String, CodingKey {
        case id
        case name
        case description
        case price
        case photoUrl = "photo_url"
        case userId = "user_id"
    }
}

extension Product {
    static var preview: Product = .init(
        id: 1,
        name: "Chair",
        description:
            "Fugiat et aute cupidatat labore elit tempor pariatur et officia nulla deserunt proident nisi ullamco. Ex incididunt adipisicing dolore pariatur dolor veniam ad exercitation duis nostrud. Fugiat occaecat enim proident ipsum et irure amet veniam dolore sunt. Ut dolor aliquip veniam ad ad fugiat proident proident labore amet cillum aute. Lorem qui commodo duis duis commodo labore eiusmod et elit.",
        price: 850,
        photoUrl: URL(string: "http://localhost:8080/uploads/chair-photo.png"),
        userId: 14
    )

    func encode() -> Data? {
        try? JSONEncoder().encode(self)
    }
}

struct CreateProductResponse: GenericServerResponse, Codable {
    let success: Bool
    let message: String
    let product: Product
}

struct DeleteProductResponse: GenericServerResponse, Codable {
    let success: Bool
    var message: String
}

struct ProductsResponse: GenericServerResponse, Codable {
    let success: Bool
    let message: String
    let products: [Product]?
}

struct UploadDataResponse: GenericServerResponse, Codable {
    let success: Bool
    let message: String
    let downloadUrl: URL?
}
