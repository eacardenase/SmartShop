//
//  ProductDetailScreen.swift
//  SmartShop
//
//  Created by Edwin Cardenas on 12/2/26.
//

import SwiftUI

struct ProductDetailScreen: View {
    let product: Product

    @Environment(ProductStore.self) var productStore
    @Environment(\.dismiss) var dismiss

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                ProductImage(photoUrl: product.photoUrl)
                    .frame(maxWidth: .infinity, alignment: .center)

                Text(product.name)
                    .font(.largeTitle)

                Text(product.description)

                Text(product.price, format: .currency(code: "USD"))
                    .font(.title.bold())
            }
        }
        .scrollIndicators(.never)
        .scrollBounceBehavior(.basedOnSize)
        .padding(.vertical, 16)
        .padding(.horizontal, 20)
        .toolbar {
            ToolbarItem(placement: .destructiveAction) {
                Button(role: .destructive) {
                    Task {
                        await deleteProduct()
                    }
                }
            }
        }
    }

    private func deleteProduct() async {
        do {
            try await productStore.deleteProduct(product)

            dismiss()
        } catch {
            print(
                "DEBUG: Failed to delete product with error: \(error.localizedDescription)"
            )
        }
    }
}

#Preview {
    NavigationStack {
        ProductDetailScreen(product: .preview)
    }
    .environment(ProductStore(httpClient: .development))
}
