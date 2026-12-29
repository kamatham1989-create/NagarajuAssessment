//
//  PaymentsTabViewModel.swift
//  NagarajuAssessment
//
//  Created by Raju on 28/12/26.
//

import Foundation
import Combine

class PaymentsTabViewModel: BaseViewModel {
    
    @Published var payments: [PaymentModel] = []

    func loadMockPayments() {
        do {
            payments = try MockJSONLoader.load(named: "MockPaymentData")
        } catch {
            payments = []
            self.toastData = ShowToast(message: error.localizedDescription)
        }
    }
    
    init(mockPayments: [PaymentModel]) {
        super.init()
        
        loadMockPayments()
    }
}

