//
//  CartScreen.swift
//  SmartShop
//
//  Created by Edwin Cardenas on 12/13/26.
//

import SwiftUI

struct CartScreen: View {
    @Environment(CartStore.self) private var cartStore

    var body: some View {
        Group {
            if let cart = cartStore.cart, !cart.cartItems.isEmpty {
                List {
                    ForEach(cart.cartItems) { cartItem in
                        Text(cartItem.product.name)

                    }
                }
            } else {
                ContentUnavailableView(
                    "No items in the cart",
                    systemImage: "cart"
                )
            }
        }
        .navigationTitle("Cart")
    }
}

#Preview {
    NavigationStack {
        CartScreen()
            .environment(CartStore(httpClient: .development))
    }
}
