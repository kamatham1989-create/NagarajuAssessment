//
//  APIEndpoints.swift
//  NagarajuAssessment
//
//  Created by Raju on 28/12/26.
//

import Foundation

final class EnvironmentConfig {
    static var selectedEnvironment: AppEnvironment = .development
}

enum AppEnvironment {
    case development
    case staging
    case preProd
    case prod
    
    var baseURL: String {
        switch self {
        case .development:
            return "https://jsonplaceholder.typicode.com/"
        case .staging:
            return "https://jsonplaceholder.typicode.com/"
        case .preProd:
            return "https://jsonplaceholder.typicode.com/"
        case .prod:
            return "https://jsonplaceholder.typicode.com/"
        }
    }
    
}

enum APIEndpoints: String {
  
    case users = "users"
    
    
    var urlString: String {
        return self.rawValue
    }
    
}


