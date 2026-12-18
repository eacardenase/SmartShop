//
//  UserStore.swift
//  SmartShop
//
//  Created by Edwin Cardenas on 12/18/26.
//

import Foundation
import Observation

@Observable
class UserStore {
    let httpClient: HTTPClient
    var userProfile: UserProfile?

    init(httpClient: HTTPClient) {
        self.httpClient = httpClient
    }

    func getUserProfile() async throws -> UserProfile {
        let resource = Resourse(
            url: Constants.Urls.userProfile,
            modelType: UserProfileResponse.self
        )

        let response = try await httpClient.load(resource)

        print("DEBUG: \(response)")

        guard response.success, let userProfile = response.userProfile else {
            throw UserError.operationFailed(response.message)
        }

        self.userProfile = userProfile

        return userProfile
    }

    func updateUserProfile(_ userProfile: UserProfile) async throws {
        let resourse = Resourse(
            url: Constants.Urls.userProfile,
            method: .put(userProfile.encode()),
            modelType: UserProfileResponse.self
        )

        let response = try await httpClient.load(resourse)

        guard response.success, let userProfile = response.userProfile else {
            throw UserError.operationFailed(response.message)
        }

        self.userProfile = userProfile
    }
}
