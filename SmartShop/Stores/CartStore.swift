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

    var total: Double {
        guard let cartItems = cart?.cartItems else {
            return 0
        }

        return cartItems.reduce(0) { total, cartItem in
            cartItem.product.price * Double(cartItem.quantity) + total
        }
    }

    var itemsCount: Int {
        cart?.cartItems.reduce(0) { total, cartItem in
            cartItem.quantity + total
        } ?? 0
    }

    func loadCart() async throws {
        let resource = Resourse(
            url: Constants.Urls.loadCart,
            modelType: CartResponse.self
        )

        let response = try await httpClient.load(resource)

        guard response.success, let cart = response.cart else {
            throw CartError.operationFailed(response.message)
        }

        self.cart = cart
    }

    func addProduct(_ product: Product, quantity: Int) async throws {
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

        guard response.success, let cartItem = response.cartItem else {
            throw CartError.operationFailed(response.message)
        }

        guard let userId = UserDefaults.standard.userId else {
            throw UserError.missingId
        }

        if cart == nil {
            cart = Cart(userId: userId)
        }

        if let index = cart?.cartItems.firstIndex(where: {
            $0.id == cartItem.id
        }) {
            cart?.cartItems[index] = cartItem
        } else {
            cart?.cartItems.append(cartItem)
        }
    }

    func updateProduct(_ product: Product, quantity: Int) async throws {
        try await addProduct(product, quantity: quantity)
    }

    func deleteCartItem(_ cartItem: CartItem) async throws {
        guard let cartItemId = cartItem.id else {
            throw CartError.cartItemNotFound
        }

        let resource = Resourse(
            url: Constants.Urls.deleteCartItem(cartItemId),
            method: .delete,
            modelType: DeleteCartItemResponse.self
        )

        let response = try await httpClient.load(resource)

        guard response.success, let cart = cart else {
            throw CartError.operationFailed(response.message)
        }

        self.cart?.cartItems = cart.cartItems.filter { $0.id != cartItemId }
    }
}
