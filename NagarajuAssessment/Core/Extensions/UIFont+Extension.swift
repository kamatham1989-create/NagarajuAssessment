//
//  UIFont+Extension.swift
//  NagarajuAssessment
//
//  Created by Raju on 28/12/26.
//

import SwiftUI

enum AppFont {
    case regular
    case medium
    case semibold
    case bold

    var weight: Font.Weight {
        switch self {
        case .regular: return .regular
        case .medium: return .medium
        case .semibold: return .semibold
        case .bold: return .bold
        }
    }
}

extension View {
    func customFont(_ weight: AppFont, _ size: CGFloat) -> some View {
        self.font(.system(size: size, weight: weight.weight))
    }
}
