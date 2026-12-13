//
//  ProductDetailScreen.swift
//  SmartShop
//
//  Created by Edwin Cardenas on 12/2/26.
//

import SwiftUI

struct ProductDetailScreen: View {
    let product: Product
    var isPrivate: Bool = false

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

                if !isPrivate {
                    Button {
                        Task {
                            await addToCart()
                        }
                    } label: {
                        Label("Add to cart", systemImage: "cart")
                            .frame(maxWidth: .infinity)
                            .frame(height: 44)
                            .background(.yellow)
                            .fontWeight(.bold)
                            .foregroundStyle(.white)
                            .clipShape(.rect(cornerRadius: 16))
                    }
                }
            }
        }
        .scrollIndicators(.never)
        .scrollBounceBehavior(.basedOnSize)
        .padding(.vertical, 16)
        .padding(.horizontal, 20)
        .toolbar {
            if isPrivate {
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

    private func addToCart() async {
        do {
            try await cartStore.addProduct(product, quantity: 1)
        } catch {
            print(
                "DEBUG: Failed to add product to cart with error: \(error.localizedDescription)"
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
