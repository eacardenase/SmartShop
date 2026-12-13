//
//  ProductDetailScreen.swift
//  SmartShop
//
//  Created by Edwin Cardenas on 12/2/26.
//

import SwiftUI

struct ProductDetailScreen: View {
    let product: Product

    @Environment(ProductStore.self) private var productStore
    @Environment(CartStore.self) private var cartStore
    @Environment(\.dismiss) var dismiss

    @State private var showUpdateProductSheet = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                ProductImage(photoUrl: product.photoUrl)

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

            ToolbarItem(placement: .primaryAction) {
                Button(role: .confirm) {
                    showUpdateProductSheet.toggle()
                } label: {
                    Image(systemName: "pencil")
                }

            }
        }
        .sheet(isPresented: $showUpdateProductSheet) {
            NavigationStack {
                AddProductScreen(product: product)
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

#Preview("Product Details") {
    NavigationStack {
        ProductDetailScreen(product: .preview)
    }
    .environment(ProductStore(httpClient: .development))
    .environment(CartStore(httpClient: .development))
}

#Preview("My Product Details") {
    NavigationStack {
        ProductDetailScreen(product: .preview, isPrivate: true)
    }
    .environment(ProductStore(httpClient: .development))
    .environment(CartStore(httpClient: .development))
}
