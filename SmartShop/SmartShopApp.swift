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
    @State private var userStore = UserStore(httpClient: .init())

    @AppStorage("userId") private var userId: Int?

    var body: some Scene {
        WindowGroup {
            HomeScreen()
                .environment(\.authenticationController, .development)
                .environment(productStore)
                .environment(cartStore)
                .environment(userStore)
                .environment(
                    \.mediaManager,
                    MediaManager(httpClient: HTTPClient())
                )
                .task(id: userId) {
                    do {
                        guard userId != nil else { return }

                        try await cartStore.loadCart()
                    } catch {
                        print(
                            "DEBUG: Failed to load cart with error: \(error.localizedDescription)"
                        )
                    }
                }
        }
    }
}
