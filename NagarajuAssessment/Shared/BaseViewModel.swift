//
//  BaseViewModel.swift
//  NagarajuAssessment
//
//  Created by Raju on 28/12/26.
//

import Foundation
import Combine

class BaseViewModel: ObservableObject {
    @Published var showErrorAlert: Bool = false
    @Published var errorMsg: String =  ""
    
    @Published var isLoading: Bool = false
    @Published var loadingMsg: String = ""
    
    @Published var toastMsg: String = ""
    @Published var showToast: Bool = false
    
    @Published var toastData:ShowToast = ShowToast(message: "") {
        didSet {
            if !toastData.message.contains("401") {
                showToast = toastData.message != ""
            }
        }
    }
}
