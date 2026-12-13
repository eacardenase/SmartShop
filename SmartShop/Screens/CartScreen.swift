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
        List(cartStore.cart?.cartItems ?? []) { cartItem in
            Text(cartItem.product.name)
        }
        .navigationTitle("Cart")
    }
}

#Preview {
    NavigationStack {
        CartScreen()
    }
}
