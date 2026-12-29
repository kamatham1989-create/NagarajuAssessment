//
//  ProfileTabViewModel.swift
//  NagarajuAssessment
//
//  Created by Raju on 28/12/26.
//

import Combine

class ProfileTabViewModel: BaseViewModel {
    @Published var showLogoutAlert = false
    
    var user: UserModel? {
            AppManager.shared.loginUser
    }
}
