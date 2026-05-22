//
//  NetworkError.swift
//  TaskExplorer
//
//  Created by Mochamad Nurkhayal Kadafi on 21/05/26.
//

import Foundation

enum NetworkError: Error, LocalizedError {
    case invalidURL
    case invalidResponse
    case invalidStatusCode(Int)
    case decodingError
    case unknown(Error)

    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "Invalid URL"

        case .invalidResponse:
            return "Invalid response from server"

        case .invalidStatusCode(let code):
            return "Request failed with status code \(code)"

        case .decodingError:
            return "Failed to decode response"

        case .unknown(let error):
            return error.localizedDescription
        }
    }
}
