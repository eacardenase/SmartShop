//
//  SmartShopApp.swift
//  SmartShop
//
//  Created by Edwin Cardenas on 9/7/26.
//

import SwiftUI

@main
struct SmartShopApp: App {
    @State private var productStore = ProductStore(httpClient: HTTPClient())
    @State private var cartStore = CartStore(httpClient: .init())

    var body: some Scene {
        WindowGroup {
            HomeScreen()
                .environment(\.authenticationController, .development)
                .environment(productStore)
                .environment(cartStore)
        }
    }
}
