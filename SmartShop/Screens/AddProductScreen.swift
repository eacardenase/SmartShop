//
//  AddProductScreen.swift
//  SmartShop
//
//  Created by Edwin Cardenas on 9/19/26.
//

import PhotosUI
import SwiftUI

struct AddProductScreen: View {
    @Environment(ProductStore.self) private var productStore
    @Environment(\.uploaderService) private var uploaderService
    @Environment(\.dismiss) var dismiss
    @AppStorage("userId") private var userId: Int?

    @State private var name = ""
    @State private var description = ""
    @State private var price: Double = 0
    @State private var selectedPhotoItem: PhotosPickerItem?
    @State private var image: UIImage?
    @State private var showImagePicker = false

    private var isFormValid: Bool {
        !name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
            && !description.trimmingCharacters(in: .whitespacesAndNewlines)
                .isEmpty
            && price > 0
    }

    var body: some View {
        NavigationStack {
            Form {
                TextField("Enter Name", text: $name)

                TextField(
                    "Price",
                    value: $price,
                    format: .number
                )
                .keyboardType(.numberPad)

                Section("Description") {
                    TextEditor(text: $description)
                        .frame(height: 100)

                    HStack(spacing: 8) {
                        Button {
                            showImagePicker.toggle()
                        } label: {
                            Image(systemName: "camera.fill")
                        }

                        PhotosPicker(
                            selection: $selectedPhotoItem,
                            matching: .images,
                            photoLibrary: .shared()
                        ) {
                            Image(systemName: "photo.on.rectangle")
                        }
                    }
                    .font(.title)
                    .foregroundStyle(.blue)
                    .buttonStyle(.plain)
                }

                if let image {
                    Section("Selected photo") {
                        Image(uiImage: image)
                            .resizable()
                            .scaledToFit()
                    }
                }
            }
            .navigationTitle("New Product")
            .onChange(of: selectedPhotoItem) { oldValue, newValue in
                selectedPhotoItem?.loadTransferable(type: Data.self) {
                    result in

                    switch result {
                    case .success(let data):
                        if let data {
                            image = UIImage(data: data)
                        }
                    case .failure(let error):
                        print(
                            "DEBUG: Failed to get selected photo with error \(error.localizedDescription)"
                        )
                    }
                }
            }
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button(role: .cancel) {
                        dismiss()
                    }
                }

                ToolbarItem(placement: .confirmationAction) {
                    Button(role: .confirm) {
                        Task {
                            await saveProduct()
                        }
                    }
                    .disabled(!isFormValid)
                }
            }
            .sheet(isPresented: $showImagePicker) {
                UIImagePickerControllerRepresentable(image: $image)
            }
        }
    }

    private func saveProduct() async {
        guard let userId else { return }

        do {
            guard let image, let imageData = image.pngData() else {
                throw ProductError.missingImage
            }

            let uploadDataResponse = try await uploaderService.upload(
                data: imageData
            )

            guard uploadDataResponse.success,
                let downloadUrl = uploadDataResponse.downloadUrl
            else {
                throw ProductError.uploadFailed(uploadDataResponse.message)
            }

            let product = Product(
                name: name,
                description: description,
                price: price,
                photoUrl: downloadUrl,
                userId: userId
            )

            try await productStore.saveProduct(product)
            dismiss()
        } catch {
            print(
                "DEBUG: Failed to save product with error: \(error.localizedDescription)"
            )
        }
    }
}

#Preview {
    NavigationStack {
        AddProductScreen()
            .environment(ProductStore(httpClient: .development))
            .environment(
                \.uploaderService,
                UploaderService(httpClient: .development)
            )
    }
}
