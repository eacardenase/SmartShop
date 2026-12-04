//
//  MediaManagerEnvironmentKey.swift
//  SmartShop
//
//  Created by Edwin Cardenas on 11/28/26.
//

import SwiftUI

private struct MediaManagerEnvironmentKey: EnvironmentKey {
    static let defaultValue = MediaManager(httpClient: .init())
}

extension EnvironmentValues {
    var mediaManager: MediaManager {
        get { self[MediaManagerEnvironmentKey.self] }
        set { self[MediaManagerEnvironmentKey.self] = newValue }
    }
}
