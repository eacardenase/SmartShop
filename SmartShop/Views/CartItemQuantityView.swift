//
//  CartItemQuantityView.swift
//  SmartShop
//
//  Created by Edwin Cardenas on 12/14/26.
//

import SwiftUI

private enum QuantityChangeType: Equatable {
    case update(Int)
    case delete
}

struct CartItemQuantityView: View {
    let cartItem: CartItem

    @Environment(CartStore.self) private var cartStore
    @State private var quantity: Int = 0
    @State private var quantityChangeType: QuantityChangeType?

    var body: some View {
        HStack(spacing: 16) {
            Button {
                if quantity == 1 {
                    quantityChangeType = .delete
                } else {
                    quantityChangeType = .update(-1)
                }
            } label: {
                Image(systemName: quantity == 1 ? "trash" : "minus")
                    .frame(width: 24, height: 24)
            }

            Text(quantity, format: .number)
                .fontWeight(.bold)

            Button {
                quantityChangeType = .update(1)
            } label: {
                Image(systemName: "plus")
                    .frame(width: 24, height: 24)
            }
        }
        .frame(width: 150)
        .background(.gray)
        .foregroundStyle(.white)
        .buttonStyle(.borderedProminent)
        .tint(.gray)
        .clipShape(.rect(cornerRadius: 16))
        .onAppear {
            quantity = cartItem.quantity
        }
        .task(id: quantityChangeType) {
            if let quantityChangeType {
                switch quantityChangeType {
                case .update(let value):
                    quantity += value

                    await updateProductQuantity(value)
                case .delete:
                    await deleteCartItem()
                }
            }

            quantityChangeType = nil
        }
    }

    private func updateProductQuantity(_ quantity: Int) async {
        do {
            try await cartStore.updateProduct(
                cartItem.product,
                quantity: quantity
            )
        } catch {
            print(
                "DEBUG: Failed to update product quantity with error: \(error.localizedDescription)"
            )
        }
    }

    private func deleteCartItem() async {
        do {
            try await cartStore.deleteCartItem(cartItem)
        } catch {
            print(
                "DEBUG: Failed to delete cart item with error: \(error.localizedDescription)"
            )
        }
    }
}

#Preview {
    CartItemQuantityView(cartItem: .preview)
        .environment(CartStore(httpClient: .development))
}
