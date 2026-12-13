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
    let httpClient: HTTPClient
    var cart: Cart?

    init(httpClient: HTTPClient) {
        self.httpClient = httpClient
    }

    func addItem(_ productId: Int, quantity: Int) async throws {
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
