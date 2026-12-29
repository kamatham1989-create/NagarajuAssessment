//
//  Router.swift
//  NagarajuAssessment
//
//  Created by Raju on 28/12/26.
//

import SwiftUI


enum Screens: Hashable {
    
    static func == (lhs: Screens, rhs: Screens) -> Bool {
        lhs.hashValue == rhs.hashValue
    }
    
    func hash(into hasher: inout Hasher) {
        
    }
    
    case login
    case accountDetails(account: BankAccount? = nil)
}

struct Router {
    var initialPath = NavigationPath()
    var homePath = NavigationPath()
    var paymentsPath = NavigationPath()
    var cardsPath = NavigationPath()
    var profilePath = NavigationPath()
    
    @ViewBuilder
    static func navigateToChildView(screen:Screens, path:Binding<NavigationPath>) -> some View {
        
        switch screen {
        case .login:
            LoginView()
            
        case .accountDetails(let account):
            let vm = AccountDetailsViewModel(selectedAccount: account)
            AccountDetailsView(path: path, viewModel: vm)
                .navigationBarBackButtonHidden()
            
        }
    }
}


extension NavigationPath {
    
    mutating func push(screen:Screens) {
        self.append(screen)
    }
    
    mutating func pop() {
        if !self.isEmpty {
            self.removeLast()
        }
    }
    
    mutating func pop(to screen:Screens) {
        
    }
    
    mutating func popToRoot()  {
        self = NavigationPath()
    }
}


