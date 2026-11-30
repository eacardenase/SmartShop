//
//  UploaderService.swift
//  SmartShop
//
//  Created by Edwin Cardenas on 11/28/26.
//

import Foundation

enum MimeType: String {
    case jpg = "image/jpg"
    case png = "image/png"

    var value: String {
        self.rawValue
    }
}

struct UploaderService {
    let httpClient: HTTPClient

    func upload(
        data: Data,
        mimeType: MimeType = .png
    ) async throws -> UploadDataResponse {
        let boundary = UUID().uuidString
        let headers = [
            "Content-Type": "multipart/form-data; boundary=\(boundary)"
        ]

        let body = createMultipartFormDataBody(
            data: data,
            mimeType: mimeType,
            boundary: boundary
        )

        let resource = Resourse(
            url: Constants.Urls.uploadImage,
            method: .post(body),
            headers: headers,
            modelType: UploadDataResponse.self
        )

        return try await httpClient.load(resource)
    }

    private func createMultipartFormDataBody(
        data: Data,
        mimeType: MimeType,
        boundary: String
    ) -> Data {
        var body = Data()
        let linebreak = "\r\n"

        body.append("--\(boundary)\(linebreak)".data(using: .utf8)!)
        body.append(
            "Content-Disposition: form-data; name=\"image\"; filename=\"upload.png\"\(linebreak)"
                .data(using: .utf8)!
        )
        body.append(
            "Content-Type: \(mimeType.value)\(linebreak)\(linebreak)".data(
                using: .utf8
            )!
        )
        body.append(data)
        body.append("\(linebreak)".data(using: .utf8)!)
        body.append("--\(boundary)--\(linebreak)".data(using: .utf8)!)

        return body
    }
}
