//
//  AppManager.swift
//  NagarajuAssessment
//
//  Created by Raju on 28/12/26.
//

import Foundation
import UIKit

class AppManager {
    static var shared : AppManager = AppManager()
    
    private init() {
        
    }
    
    var loginUser: UserModel?
    var selectedAccount: BankAccount?
    
    var hasNotch: Bool {
        return UIApplication.shared.hasNotch
    }
    
}


