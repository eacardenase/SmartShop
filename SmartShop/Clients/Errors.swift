//
//  Errors.swift
//  SmartShop
//
//  Created by Edwin Cardenas on 9/17/26.
//

import Foundation

enum ProductsError: Error {
    case message(String?)
}

enum ProductError: Error {
    case missingUserId
    case productNotFound
    case invalidPrice
    case operationFailed(String)
    case missingImage
    case uploadFailed(String)
}

enum UserError: Error {
    case missingId
    case operationFailed(String)
}

enum CartError: Error {
    case cartItemNotFound
    case operationFailed(String)
}
