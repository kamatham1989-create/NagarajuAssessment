//
//  HomeTabViewModel.swift
//  NagarajuAssessment
//
//  Created by Raju on 28/12/26.
//

import Foundation
import Combine

class HomeTabViewModel: BaseViewModel {
    
    private let network: APIServiceProtocol
    @Published var firstUser: UserModel?
    @Published var mockAccounts: [BankAccount] = []

    private func loadMockAccounts() {
        do {
            mockAccounts = try MockJSONLoader.load(named: "MockAccountData")
        } catch {
            mockAccounts = []
            self.toastData = ShowToast(message: error.localizedDescription)
        }
    }
    
    init(network: APIServiceProtocol = APIManager()) {
        self.network = network
        super.init()
        
        loadMockAccounts()
    }
    
    func getUsers() async {
        self.isLoading = true
        
        defer {
            self.isLoading = false
        }
        
        do {
            let users: [UserModel] = try await network.request(APIEndpoints.users.urlString,
                                                               method: .get,
                                                               queryItems: [], headers: [:], body: nil)
            //request()
            self.firstUser = users.first
            AppManager.shared.loginUser = firstUser
            UserStorage.save(firstUser)
        } catch is CancellationError {
            // Ignore task cancellation from pull-to-refresh or view teardown
        } catch let urlError as URLError where urlError.code == .cancelled {
            // Ignore URLSession cancellation
        } catch {
            self.toastData = ShowToast(message: error.localizedDescription)
        }
    }
}


