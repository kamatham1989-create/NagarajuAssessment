//
//  APIError.swift
//  NagarajuAssessment
//
//  Created by Raju on 28/12/26.
//

import Foundation


enum APIError: Error, LocalizedError {
    case invalidURL
    case invalidResponse
    case httpStatus(statusCode: Int)
    case decodingError(Error)
    case encodingError
    case unknown(Error)
    case none
    
    var errorDescription: String? {
        switch self {
            case .invalidURL:
                return "The requested URL is invalid."
            case .invalidResponse:
                return "The expected response is invalid."
            case .httpStatus(let statusCode):
                return "Request failed with status code \(statusCode)."
            case .decodingError(let error):
                return "Failed to decode the response. \(error.localizedDescription)"
            case .encodingError:
                return "Failed to encode request body."
            case .unknown(let error):
                return error.localizedDescription
            case .none:
                return ""
        }
    }
}

enum HTTPMethod: String {
    case get = "GET"
    case post = "POST"
    case put = "PUT"
    case patch = "PATCH"
    case delete = "DELETE"
}


