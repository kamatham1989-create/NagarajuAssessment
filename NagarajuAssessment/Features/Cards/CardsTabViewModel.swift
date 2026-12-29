//
//  CardsTabViewModel.swift
//  NagarajuAssessment
//
//  Created by Raju on 28/12/26.
//

import Foundation
import Combine

class CardsTabViewModel: BaseViewModel {
    @Published var cards: [BankAccount] = []

    func loadMockCards() {
        do {
            cards = try MockJSONLoader.load(named: "MockCardData")
        } catch {
            cards = []
            self.toastData = ShowToast(message: error.localizedDescription)
        }
    }
    
    init(mockcards: [BankAccount]) {
        super.init()
        
        loadMockCards()
    }
}
