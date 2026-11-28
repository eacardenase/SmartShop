//
//  UploaderEnvironmentKey.swift
//  SmartShop
//
//  Created by Edwin Cardenas on 11/28/26.
//

import SwiftUI

private struct UploaderServiceEnvironmentKey: EnvironmentKey {
    static let defaultValue = UploaderService(httpClient: .init())
}

extension EnvironmentValues {
    var uploaderService: UploaderService {
        get { self[UploaderServiceEnvironmentKey.self] }
        set { self[UploaderServiceEnvironmentKey.self] = newValue }
    }
}
