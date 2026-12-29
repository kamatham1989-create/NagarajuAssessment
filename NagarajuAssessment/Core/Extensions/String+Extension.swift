//
//  String+Extension.swift
//  NagarajuAssessment
//
//  Created by Raju on 29/12/26.
//

import Foundation

extension String {
    func maskedNumber(visibleLastDigits: Int = 4, maskCharacter: Character = "*") -> String {
        let trimmed = trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return "" }

        let count = trimmed.count
        guard count > visibleLastDigits else { return trimmed }

        let maskedCount = count - visibleLastDigits
        let prefix = String(repeating: maskCharacter, count: maskedCount)
        let suffix = trimmed.suffix(visibleLastDigits)
        return prefix + suffix
    }
}
