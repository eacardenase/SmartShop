//
//  Constants.swift
//  SmartShop
//
//  Created by Edwin Cardenas on 9/10/26.
//

import Foundation

struct Constants {
    struct Urls {
        static let register = URL(string: "http://localhost:8080/api/auth/register")!
        static let login = URL(string: "http://localhost:8080/api/auth/login")!
        static let products = URL(string: "http://localhost:8080/api/products")!
        static let myProducts = URL(string: "http://localhost:8080/api/products")!
        static let uploadImage = URL(string: "http://localhost:8080/api/products/upload")!
        static let loadCart = URL(string: "http://localhost:8080/api/cart")!
        static let cartItems = URL(string: "http://localhost:8080/api/cart/items")!
        static let userProfile = URL(string: "http://localhost:8080/api/profile")!

        static func loadProducts(for userId: Int) -> URL {
            URL(string: "http://localhost:8080/api/products/user/\(userId)")!
        }

        static func updateProduct(with productId: Int) -> URL {
            URL(string: "http://localhost:8080/api/products/\(productId)")!
        }

        static func deleteProduct(_ productId: Int) -> URL {
            URL(string: "http://localhost:8080/api/products/\(productId)")!
        }

        static func deleteCartItem(_ cartItemId: Int) -> URL {
            URL(string: "http://localhost:8080/api/cart/items/\(cartItemId)")!
        }
    }
}
