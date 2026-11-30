//
//  UIImagePickerControllerRepresentable.swift
//  SmartShop
//
//  Created by Edwin Cardenas on 11/28/26.
//

import SwiftUI

struct UIImagePickerControllerRepresentable: UIViewControllerRepresentable {
    @Binding var image: UIImage?

    class Coordinator: NSObject,
        UINavigationControllerDelegate,
        UIImagePickerControllerDelegate
    {
        @Binding var image: UIImage?

        init(image: Binding<UIImage?>) {
            self._image = image
        }

        func imagePickerController(
            _ picker: UIImagePickerController,
            didFinishPickingMediaWithInfo info: [UIImagePickerController
                .InfoKey: Any]
        ) {
            guard let newImage = info[.originalImage] as? UIImage else {
                return
            }

            image = newImage

            picker.dismiss(animated: true)
        }
    }

    func makeUIViewController(context: Context) -> UIImagePickerController {
        let vc = UIImagePickerController()

        vc.allowsEditing = false
        vc.delegate = context.coordinator
        vc.sourceType = .camera

        return vc
    }

    /// From SwiftUI to UIKit
    func updateUIViewController(
        _ uiViewController: UIImagePickerController,
        context: Context
    ) {
        //
    }

    /// From UIKit to SwiftUI
    func makeCoordinator() -> Coordinator {
        Coordinator(image: $image)
    }
}
