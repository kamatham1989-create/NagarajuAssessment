//
//  InputValidator.swift
//  NagarajuAssessment
//
//  Created by Raju on 28/12/26.
//


import Foundation

enum InputValidator {

    static func validateUsername(_ username: String) -> String? {

        let trimmedUsername = username.trimmingCharacters(
            in: .whitespacesAndNewlines
        )

        guard !trimmedUsername.isEmpty else {
            return "Username is required"
        }

        guard trimmedUsername.count >= 3 else {
            return "Username must be at least 3 characters"
        }

        guard trimmedUsername.count <= 20 else {
            return "Username cannot exceed 20 characters"
        }

        let usernameRegex = #"^[A-Za-z0-9_]+$"#

        let isValid = trimmedUsername.range(
            of: usernameRegex,
            options: .regularExpression
        ) != nil

        guard isValid else {
            return "Only letters, numbers and underscore are allowed"
        }

        return nil
    }

    static func validatePassword(_ password: String) -> String? {

        guard !password.isEmpty else {
            return "Password is required"
        }

        guard password.count >= 8 else {
            return "Password must contain at least 8 characters"
        }

        guard password.rangeOfCharacter(
            from: .uppercaseLetters
        ) != nil else {
            return "Password must contain an uppercase letter"
        }

        guard password.rangeOfCharacter(
            from: .lowercaseLetters
        ) != nil else {
            return "Password must contain a lowercase letter"
        }

        guard password.rangeOfCharacter(
            from: .decimalDigits
        ) != nil else {
            return "Password must contain a number"
        }

        return nil
    }
}


