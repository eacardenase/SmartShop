//
//  CartStore.swift
//  SmartShop
//
//  Created by Edwin Cardenas on 12/12/26.
//

import Observation

@Observable
class CartStore {
    let httpClient: HTTPClient
    var cart: Cart?

    init(httpClient: HTTPClient) {
        self.httpClient = httpClient
    }
}
