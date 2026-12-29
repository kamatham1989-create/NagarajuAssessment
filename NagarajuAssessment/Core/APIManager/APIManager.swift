//
//  APIManager.swift
//  NagarajuAssessment
//
//  Created by Raju on 28/12/26.
//

import Foundation


protocol APIServiceProtocol {
    func request<T: Decodable>(_ endpoint: String,
                               method: HTTPMethod,
                               queryItems: [URLQueryItem],
                               headers: [String: String],
                               body: Data?
                             ) async throws -> T
}


final class APIManager: APIServiceProtocol {
    private let session: URLSession
    private let decoder: JSONDecoder
    private let encoder: JSONEncoder
    
    init(session: URLSession = .shared,
         decoder: JSONDecoder = JSONDecoder(),
         encoder: JSONEncoder = JSONEncoder())  {
            self.session = session
            self.decoder = decoder
            self.encoder = encoder
    }
    
    
    func request<T: Decodable>(
         _ endpoint: String,
         method: HTTPMethod = .get,
         queryItems: [URLQueryItem] = [],
         headers: [String: String] = [:],
         body: Data? = nil
     ) async throws -> T {
         let (data, _) = try await perform(endpoint: endpoint,
                                           method: method,
                                           queryItems: queryItems,
                                           headers: headers,
                                           body: body
                                          )

         do {
             return try decoder.decode(T.self, from: data)
         } catch {
             throw APIError.decodingError(error)
         }
     }
    
    private func perform(
            endpoint: String,
            method: HTTPMethod,
            queryItems: [URLQueryItem],
            headers: [String: String],
            body: Data?
        ) async throws -> (Data, HTTPURLResponse) {
           // let url = try resolveURL(endpoint: endpoint, queryItems: queryItems)
            
            let urlString = EnvironmentConfig.selectedEnvironment.baseURL + endpoint
            guard let url = URL(string: urlString) else {
                throw APIError.invalidURL
            }

            var request = URLRequest(url: url)
            request.httpMethod = method.rawValue
            request.httpBody = body

            headers.forEach { key, value in
                request.setValue(value, forHTTPHeaderField: key)
            }
            if body != nil && request.value(forHTTPHeaderField: "Content-Type") == nil {
                request.setValue(APIParamKeys.contentType, forHTTPHeaderField: "Content-Type")
            }

            let (data, response) = try await session.data(for: request)

            guard let httpResponse = response as? HTTPURLResponse else {
                throw APIError.invalidResponse
            }
            guard (200...299).contains(httpResponse.statusCode) else {
                throw APIError.httpStatus(statusCode: httpResponse.statusCode)
            }

            return (data, httpResponse)
        }
    /*
    private func resolveURL(endpoint: String, queryItems: [URLQueryItem]) throws -> URL {
        
         let rawURL: URL?
         if endpoint.lowercased().hasPrefix("http://") || endpoint.lowercased().hasPrefix("https://") {
             rawURL = URL(string: endpoint)
         } else {
             let cleanPath = endpoint.hasPrefix("/") ? String(endpoint.dropFirst()) : endpoint
             rawURL = baseURL?.appendingPathComponent(cleanPath)
         }

         guard let base = rawURL, var components = URLComponents(url: base, resolvingAgainstBaseURL: false) else {
             throw APIError.invalidURL
         }

         if !queryItems.isEmpty {
             components.queryItems = (components.queryItems ?? []) + queryItems
         }

         guard let finalURL = components.url else {
             throw APIError.invalidURL
         }
         return finalURL
     }
    */
}
