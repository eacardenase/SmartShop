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
                ScrollView {
                    VStack(spacing: 20) {
                        ForEach(cart.cartItems) { cartItem in
                            CartItemCellView(cartItem: cartItem)
                        }

                        Button {

                        } label: {
                            Text(
                                "Proceed to checkout ^[(\(cartStore.itemsCount) Item](inflect: true))"
                            )
                            .bold()
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(.green)
                            .foregroundStyle(.white)
                            .clipShape(.rect(cornerRadius: 16))
                        }
                    }
                }
                .padding()
            } else {
                ContentUnavailableView(
                    "No items in the cart",
                    systemImage: "cart"
                )
            }
        }
        .navigationTitle(
            "Total: \(cartStore.total.formatted(.currency(code: "USD")))"
        )
    }
}

#Preview {
    NavigationStack {
        CartScreen()
            .environment(CartStore(httpClient: .development))
    }
}
