//
//  MockNetworkService.swift
//  NagarajuAssessmentTests
//
//  Created by Raju on 29/12/26.
//

import Foundation
@testable import NagarajuAssessment

enum MockNetworkError: Error, LocalizedError {
    case serverFailure

    var errorDescription: String? {
        "Simulated API failure"
    }
}

final class MockNetworkService: APIServiceProtocol {
    enum ResultMode {
        case success([UserModel])
        case failure(Error)
    }

    private let mode: ResultMode
    private(set) var recordedEndpoints: [String] = []

    init(mode: ResultMode) {
        self.mode = mode
    }

    func request<T: Decodable>(
        _ endpoint: String,
        method: HTTPMethod = .get,
        queryItems: [URLQueryItem] = [],
        headers: [String: String] = [:],
        body: Data? = nil
    ) async throws -> T {
        recordedEndpoints.append(endpoint)

        switch mode {
        case .failure(let error):
            throw error
        case .success(let users):
            let data = try JSONEncoder().encode(users)
            return try JSONDecoder().decode(T.self, from: data)
        }
    }

    func request(
        _ endpoint: String,
        method: HTTPMethod = .delete,
        queryItems: [URLQueryItem] = [],
        headers: [String: String] = [:],
        body: Data? = nil
    ) async throws {
        recordedEndpoints.append(endpoint)
        if case .failure(let error) = mode {
            throw error
        }
    }
}
