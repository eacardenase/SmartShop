//
//  CartStore.swift
//  SmartShop
//
//  Created by Edwin Cardenas on 12/12/26.
//

import Foundation
import Observation

@Observable
class CartStore {
    private let httpClient: HTTPClient
    var cart: Cart?

    init(httpClient: HTTPClient) {
        self.httpClient = httpClient
    }

    func add(_ product: Product, quantity: Int) async throws {
        guard let productId = product.id else {
            throw ProductError.productNotFound
        }

        let body = ["productId": productId, "quantity": quantity]
        let bodyData = try JSONEncoder().encode(body)
        let resource = Resourse(
            url: Constants.Urls.cartItems,
            method: .post(bodyData),
            modelType: CartItemResponse.self
        )

        let response = try await httpClient.load(resource)

        guard response.success else {
            return
        }
    }
}
