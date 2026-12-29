//
//  LoginViewModel.swift
//  NagarajuAssessment
//
//  Created by Raju on 28/12/26.
//

import Foundation
import Observation

@Observable
class LoginViewModel: Observable {
    var username: String = "" //"testuser"
    var password: String = "" //Password123"
    
    var usernameError: String?
    var passwordError: String?
    var isValidCredentials = false
    
    
    func validateInputs() {

        usernameError = InputValidator.validateUsername(username)

        passwordError = InputValidator.validatePassword(password)

        self.isValidCredentials = usernameError == nil &&
                      passwordError == nil

    }
}
