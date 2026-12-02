//
//  MyProductListScreen.swift
//  SmartShop
//
//  Created by Edwin Cardenas on 9/19/26.
//

import SwiftUI

struct MyProductListScreen: View {
    @State private var isPresented = false
    @Environment(ProductStore.self) private var productStore
    @AppStorage("userId") var userId: Int?

    var body: some View {
        List(productStore.myProducts) { product in
            MyProductCellView(product: product)
        }
        .listStyle(.plain)
        .navigationTitle("My Products")
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button("Add", systemImage: "plus", role: .confirm) {
                    isPresented.toggle()
                }
            }
        }
        .sheet(isPresented: $isPresented) {
            AddProductScreen()
        }
        .task {
            await loadMyProducts()
        }
    }

    private func loadMyProducts() async {
        do {
            try await productStore.loadProducts(for: userId)
        } catch {
            print(
                "DEBUG: Failed to load all products with error: \(error.localizedDescription)"
            )
        }
    }
}

struct MyProductCellView: View {
    var product: Product

    var body: some View {
        HStack(spacing: 20) {
            AsyncImage(url: product.photoUrl) { img in
                img
                    .resizable()
                    .frame(width: 100, height: 100)
                    .clipShape(.rect(cornerRadius: 25, style: .continuous))
                    .scaledToFit()
            } placeholder: {
                ZStack {
                    Rectangle()
                        .fill(.gray.opacity(0.5))
                        .clipShape(.rect(cornerRadius: 25))
                        .frame(width: 100, height: 100)

                    ProgressView()
                }
            }

            HStack(alignment: .top) {
                Text(product.name)
                    .font(.title)

                Spacer()

                Text(product.price, format: .currency(code: "USD"))
                    .font(.title2)
            }
        }
    }
}

#Preview {
    NavigationStack {
        MyProductListScreen()
            .environment(ProductStore(httpClient: .development))
    }
}
