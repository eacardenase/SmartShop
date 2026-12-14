//
//  CartItemCellView.swift
//  SmartShop
//
//  Created by Edwin Cardenas on 12/13/26.
//

import SwiftUI

struct CartItemCellView: View {
    let cartItem: CartItem

    var body: some View {
        HStack(alignment: .top, spacing: 20) {
            ProductImage(photoUrl: cartItem.product.photoUrl)
                .frame(width: 100, height: 100)

            VStack(alignment: .leading) {
                Text(cartItem.product.name)
                    .font(.title3)

                Text(cartItem.product.price, format: .currency(code: "USD"))
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
    }
}
