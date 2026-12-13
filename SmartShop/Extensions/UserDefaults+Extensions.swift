//
//  UserDefaults+Extensions.swift
//  SmartShop
//
//  Created by Edwin Cardenas on 12/13/26.
//

import Foundation

extension UserDefaults {
    private enum Keys {
        static let userId = "userId"
    }

    var userId: Int? {
        get {
            let id = integer(forKey: Keys.userId)

            return id == 0 ? nil : id
        }

        set {
            set(newValue, forKey: Keys.userId)
        }
    }
}
