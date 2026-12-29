//
//  LoginViewModelTests.swift
//  NagarajuAssessmentTests
//
//  Created by Raju on 29/12/26.
//

import XCTest
@testable import NagarajuAssessment

@MainActor
final class LoginViewModelTests: XCTestCase {
    
    func test_validCredentials_succeedsWithNoErrors() {
        let viewModel = LoginViewModel()
        viewModel.username = "testuser"
        viewModel.password = "Password123"
        
        viewModel.validateInputs()
        
        XCTAssertTrue(viewModel.isValidCredentials)
        XCTAssertNil(viewModel.usernameError)
        XCTAssertNil(viewModel.passwordError)
    }
    
    func test_invalidCredentials_returnsExpectedErrors() {
        let viewModel = LoginViewModel()
        viewModel.username = "t!"
        viewModel.password = "short"
        
        viewModel.validateInputs()
        
        XCTAssertFalse(viewModel.isValidCredentials)
        XCTAssertEqual(viewModel.usernameError, "Only letters, numbers and underscore are allowed")
        XCTAssertEqual(viewModel.passwordError, "Password must contain at least 8 characters")
    }
    
    func test_fetchUsers_success_populatesFirstUserAndClearsLoading() async throws {
        let users = try MockJSONLoader.loadUsers(
            named: "MockUserData",
            bundle: Bundle(for: type(of: self))
        )
        let expectedUser = try XCTUnwrap(users.first)
        
        let mockNetwork = MockNetworkService(mode: .success([expectedUser]))
        let viewModel = HomeTabViewModel(network: mockNetwork)
        
        await viewModel.getUsers()
        
        XCTAssertEqual(viewModel.firstUser?.id, expectedUser.id)
        XCTAssertEqual(viewModel.firstUser?.name, expectedUser.name)
        XCTAssertEqual(viewModel.firstUser?.email, expectedUser.email)
        XCTAssertFalse(viewModel.isLoading)
        XCTAssertFalse(viewModel.showToast)
        XCTAssertEqual(mockNetwork.recordedEndpoints, [APIEndpoints.users.urlString])
    }
    
    
    
    func test_fetchUsers_failure_showsErrorToastAndKeepsUserNil() async {
        let mockNetwork = MockNetworkService(mode: .failure(MockNetworkError.serverFailure))
        let viewModel = HomeTabViewModel(network: mockNetwork)
        
        await viewModel.getUsers()
        
        XCTAssertNil(viewModel.firstUser)
        XCTAssertFalse(viewModel.isLoading)
        XCTAssertTrue(viewModel.showToast)
        XCTAssertEqual(viewModel.toastData.message, MockNetworkError.serverFailure.localizedDescription)
    }
    
}

enum MockJSONLoader {
    static func loadUsers(named fileName: String = "MockUserData",
                          bundle: Bundle = Bundle(for: XCTestCase.self)
    ) throws -> [UserModel] {
        guard let url = bundle.url(forResource: fileName, withExtension: "json") else {
            throw NSError(domain: "MockJSONLoader", code: 1, userInfo: [
                NSLocalizedDescriptionKey: "Missing \(fileName).json in test bundle"
            ])
        }
        let data = try Data(contentsOf: url)
        return try JSONDecoder().decode([UserModel].self, from: data)
    }
}
