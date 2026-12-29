//
//  AppRootManager.swift
//  NagarajuAssessment
//
//  Created by Raju on 28/12/26.
//


import Combine

class AppRootManager:ObservableObject {
    
    @Published var rootView: RootView = .login
    @Published var router = Router()
    
    @Published var isLaunching = true
    
    init() {
        
    }
}

enum RootView {
    case login
    
    case homeTab
    case paymentsTab
    case cardsTab
    case profileTab
}
