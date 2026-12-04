//
//  AddProductScreen.swift
//  SmartShop
//
//  Created by Edwin Cardenas on 9/19/26.
//

import PhotosUI
import SwiftUI

struct AddProductScreen: View {
    var product: Product?

    @Environment(ProductStore.self) private var productStore
    @Environment(\.mediaManager) private var mediaManager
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
            .navigationTitle("\(product == nil ? "New" : "Update") Product")
            .task(id: selectedPhotoItem) {
                guard
                    let selectedPhotoItem,
                    let data = try? await selectedPhotoItem.loadTransferable(
                        type: Data.self
                    )
                else {
                    print("DEBUG: Failed to get selected photo.")

                    return
                }

                image = UIImage(data: data)
            }
            .task {
                guard let product else { return }

                name = product.name
                price = product.price
                description = product.description

                do {
                    guard
                        let data = try await mediaManager.download(
                            from: product.photoUrl
                        )
                    else { return }

                    image = UIImage(data: data)
                } catch {
                    print(
                        "DEBUG: Failed to download product image with error: \(error.localizedDescription)"
                    )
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

            let uploadDataResponse = try await mediaManager.upload(
                data: imageData
            )

            guard uploadDataResponse.success,
                let downloadUrl = uploadDataResponse.downloadUrl
            else {
                throw ProductError.uploadFailed(uploadDataResponse.message)
            }

            let product = Product(
                id: product?.id,
                name: name,
                description: description,
                price: price,
                photoUrl: downloadUrl,
                userId: userId
            )

            if self.product == nil {
                try await productStore.saveProduct(product)
            } else {
                try await productStore.updateProduct(product)
            }

            dismiss()
        } catch {
            print(
                "DEBUG: Failed to save product with error: \(error.localizedDescription)"
            )
        }
    }
}

#Preview("New Product") {
    NavigationStack {
        AddProductScreen(product: nil)
            .environment(ProductStore(httpClient: .development))
            .environment(\.mediaManager, MediaManager(httpClient: .development))
    }
}

#Preview("Update Product") {
    NavigationStack {
        AddProductScreen(product: .preview)
            .environment(ProductStore(httpClient: .development))
            .environment(\.mediaManager, MediaManager(httpClient: .development))
    }
}
