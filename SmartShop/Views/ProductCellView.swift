//
//  ProductCellView.swift
//  SmartShop
//
//  Created by Edwin Cardenas on 9/17/26.
//

import SwiftUI

struct ProductCellView: View {
    let product: Product
    let isPrivate: Bool

    init(product: Product, isPrivate: Bool = false) {
        self.product = product
        self.isPrivate = isPrivate
    }

    var body: some View {
        if isPrivate {
            HStack(spacing: 20) {
                ProductImage(photoUrl: product.photoUrl)
                    .frame(width: 100, height: 100)

                ProductDetails(
                    name: product.name,
                    price: product.price,
                    isPrivate: isPrivate
                )
                .padding(.horizontal, 16)
            }
        } else {
            VStack {
                ProductImage(photoUrl: product.photoUrl)
                    .frame(width: 300, height: 300)

                ProductDetails(name: product.name, price: product.price)
                    .padding(.horizontal, 16)
            }
        }
    }
}

struct ProductImage: View {
    let photoUrl: URL?

    var body: some View {
        AsyncImage(url: photoUrl) { img in
            img
                .resizable()
                .clipShape(.rect(cornerRadius: 25, style: .continuous))
                .scaledToFit()
        } placeholder: {
            ZStack {
                Rectangle()
                    .fill(.gray.opacity(0.5))
                    .clipShape(.rect(cornerRadius: 25))
                    .scaledToFit()

                ProgressView()
            }
        }
    }
}

private struct ProductDetails: View {
    let name: String
    let price: Double
    let isPrivate: Bool

    init(name: String, price: Double, isPrivate: Bool = false) {
        self.name = name
        self.price = price
        self.isPrivate = isPrivate
    }

    var body: some View {
        HStack(alignment: isPrivate ? .top : .center) {
            Text(name)
                .font(.title)

            Spacer()

            Text(price, format: .currency(code: "USD"))
                .font(.title2)
        }
    }
}

#Preview {
    ProductCellView(product: Product.preview)
}
