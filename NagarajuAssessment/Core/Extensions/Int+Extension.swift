//
//  Int+Extension.swift
//  NagarajuAssessment
//
//  Created by Raju on 29/12/26.
//

import Foundation
import SwiftUI

extension Int {

    var cardBackgroundColor: Color {
        self % 2 == 0
            ? Color.appTheme.opacity(0.15)
            : Color.appBg
    }
}
