//
//  UserStorage.swift
//  NagarajuAssessment
//
//  Created by Raju on 29/12/26.
//

import Foundation

enum UserStorage {
    private static let loginUserKey = "loginUser"

    static func save(_ user: UserModel?) {
        let defaults = UserDefaults.standard
        guard let user else {
            defaults.removeObject(forKey: loginUserKey)
            return
        }

        if let data = try? JSONEncoder().encode(user) {
            defaults.set(data, forKey: loginUserKey)
        }
    }

    static func getUser() -> UserModel? {
        guard let data = UserDefaults.standard.data(forKey: loginUserKey) else {
            return nil
        }
        return try? JSONDecoder().decode(UserModel.self, from: data)
    }

    static func clear() {
        UserDefaults.standard.removeObject(forKey: loginUserKey)
    }
}
