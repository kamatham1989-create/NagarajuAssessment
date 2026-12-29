//
//  BankAccount.swift
//  NagarajuAssessment
//
//  Created by Raju on 29/12/26.
//

import Foundation

struct BankAccount: Codable, Identifiable {
    let id: Int
    let accountType: String
    let accountNumber: String
    let balance: String
    
    enum CodingKeys: String, CodingKey {
        case id = "id"
        case accountType = "account_type"
        case accountNumber = "account_number"
        case balance = "balance"
    }
}


enum MockJSONLoader {

    static func load<T: Decodable>(
        named fileName: String,
        as type: T.Type = T.self,
        bundle: Bundle = .main
    ) throws -> T {

        guard let url = bundle.url(
            forResource: fileName,
            withExtension: "json"
        ) else {
            throw NSError(
                domain: "MockJSONLoader",
                code: 1,
                userInfo: [
                    NSLocalizedDescriptionKey:
                        "Missing \(fileName).json in bundle"
                ]
            )
        }

        let data = try Data(contentsOf: url)

        return try JSONDecoder().decode(T.self, from: data)
    }
}

