//
//  AccountDetailsViewModel.swift
//  NagarajuAssessment
//
//  Created by Raju on 29/12/26.
//

import Foundation

class AccountDetailsViewModel: BaseViewModel {
    var selectedAccount: BankAccount?
    
    init(selectedAccount: BankAccount? = nil) {
        self.selectedAccount = selectedAccount
    }
}
