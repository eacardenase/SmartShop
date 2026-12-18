//
//  ProfileScreen.swift
//  SmartShop
//
//  Created by Edwin Cardenas on 9/11/26.
//

import SwiftUI

struct ProfileScreen: View {
    @AppStorage("userId") private var userId: Int?
    @Environment(CartStore.self) private var cartStore
    @Environment(UserStore.self) private var userStore

    @State private var firstName = ""
    @State private var lastName = ""
    @State private var street = ""
    @State private var city = ""
    @State private var state = ""
    @State private var zipCode = ""
    @State private var country = ""
    @State private var updatingUserProfile = false

    private var isFormValid: Bool {
        !firstName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
            && !lastName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
            && !street.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
            && !city.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
            && !state.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
            && !country.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
            && isValidZipCode(zipCode)
    }

    private func isValidZipCode(_ zipCode: String) -> Bool {
        let zipCodeRegex = "^[0-9]{5}(-[0-9]{4})?$"

        return NSPredicate(format: "SELF MATCHES %@", zipCodeRegex)
            .evaluate(with: zipCode)
    }

    var body: some View {
        List {
            Section("Personal Information") {
                TextField("First name", text: $firstName)
                TextField("Last name", text: $lastName)
            }

            Section("Address") {
                TextField("Street", text: $street)
                TextField("City", text: $city)
                TextField("State", text: $state)
                TextField("Zipcode", text: $zipCode)
                TextField("Country", text: $country)
            }

            Button("Sign out") {
                KeychainStore<String>.delete("jwt_token")
                userId = nil
                cartStore.cart = nil
            }
        }
        .navigationTitle("Profile")
        .toolbar {
            ToolbarItem(placement: .confirmationAction) {
                Button(role: .confirm) {
                    Task {
                        await updateUserInfo()
                    }
                }
                .disabled(!isFormValid)
            }
        }
        .task {
            do {
                let userProfile = try await userStore.getUserProfile()

                firstName = userProfile.firstName ?? ""
                lastName = userProfile.lastName ?? ""
                street = userProfile.street ?? ""
                city = userProfile.city ?? ""
                state = userProfile.state ?? ""
                country = userProfile.country ?? ""
                zipCode = userProfile.zipCode ?? ""
            } catch {
                print(
                    "DEBUG: Failed to get user profile with error: \(error.localizedDescription)"
                )
            }

        }
    }

    private func updateUserInfo() async {
        let userProfile = UserProfile(
            firstName: firstName,
            lastName: lastName,
            street: street,
            city: city,
            state: state,
            country: country,
            zipCode: zipCode
        )

        do {
            try await userStore.updateUserProfile(userProfile)
        } catch {
            print(
                "DEBUG: Failed to update user profile with error: \(error.localizedDescription)"
            )
        }
    }
}

#Preview {
    NavigationStack {
        ProfileScreen()
    }
    .environment(CartStore(httpClient: .development))
    .environment(UserStore(httpClient: .development))
}
