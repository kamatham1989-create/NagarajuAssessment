//
//  UIApplication+extension.swift
//  NagarajuAssessment
//
//  Created by Raju on 28/12/26.
//

import UIKit
import SwiftUI

extension UIApplication {
    var hasNotch: Bool {
        let keyWindow = UIApplication.shared.connectedScenes
            .compactMap { $0 as? UIWindowScene }
            .flatMap { $0.windows }
            .first { $0.isKeyWindow }
        
        let topInset = keyWindow?.safeAreaInsets.top ?? 0
        return topInset > 20 
    }
}
