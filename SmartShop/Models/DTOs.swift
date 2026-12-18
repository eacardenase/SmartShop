//
//  DTOs.swift
//  SmartShop
//
//  Created by Edwin Cardenas on 9/10/26.
//

import Foundation

protocol GenericServerResponse: Codable {
    var success: Bool { get }
    var message: String { get }
}

nonisolated struct ErrorResponse: GenericServerResponse {
    let success: Bool
    let message: String
}

nonisolated struct RegisterResponse: GenericServerResponse {
    let success: Bool
    let message: String
}

nonisolated struct LoginResponse: GenericServerResponse {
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

extension Encodable {
    func encode() -> Data? {
        try? JSONEncoder().encode(self)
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
}

nonisolated struct CreateProductResponse: GenericServerResponse {
    let success: Bool
    let message: String
    let product: Product?
}

nonisolated struct UpdateProductResponse: GenericServerResponse {
    let success: Bool
    let message: String
    let product: Product?
}

nonisolated struct DeleteProductResponse: GenericServerResponse {
    let success: Bool
    var message: String
}

nonisolated struct ProductsResponse: GenericServerResponse {
    let success: Bool
    let message: String
    let products: [Product]?
}

nonisolated struct UploadDataResponse: GenericServerResponse {
    let success: Bool
    let message: String
    let downloadUrl: URL?
}

struct CartItem: Codable, Identifiable {
    var id: Int?
    var product: Product
    var quantity: Int = 1
}

extension CartItem {
    static let preview = CartItem(product: .preview)
}

struct Cart: Codable {
    var id: Int?
    let userId: Int
    var cartItems = [CartItem]()

    enum CodingKeys: String, CodingKey {
        case id
        case userId = "user_id"
        case cartItems = "cart_items"
    }
}

nonisolated struct CartItemResponse: GenericServerResponse {
    let success: Bool
    let message: String
    var cartItem: CartItem?
}

nonisolated struct CartResponse: GenericServerResponse {
    let success: Bool
    let message: String
    let cart: Cart?
}

nonisolated struct DeleteCartItemResponse: GenericServerResponse {
    var success: Bool
    var message: String
}

struct UserProfile: Codable {
    let firstName: String?
    let lastName: String?
    let street: String?
    let city: String?
    let state: String?
    let country: String?
    let zipCode: String?

    enum CodingKeys: String, CodingKey {
        case street, city, state, country
        case firstName = "first_name"
        case lastName = "last_name"
        case zipCode = "zip_code"
    }
}

nonisolated struct UserProfileResponse: GenericServerResponse {
    var success: Bool
    var message: String
    var userProfile: UserProfile?
}
