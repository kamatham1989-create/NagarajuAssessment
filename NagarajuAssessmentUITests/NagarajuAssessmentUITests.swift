//
//  NagarajuAssessmentUITests.swift
//  NagarajuAssessmentUITests
//
//  Created by Raju on 28/12/26.
//

import XCTest

final class NagarajuAssessmentUITests: XCTestCase {
    var app: XCUIApplication!
    
    override func setUpWithError() throws {
        continueAfterFailure = false
        app = XCUIApplication()
        
        // Reseting the session to navigate the test case to login screen
        app.launchArguments.append("-resetSession")
        app.launch()
    }
    
    func testLoginScreenElementsAreDisplayed() {
        
        XCTAssertTrue(
            app.textFields["usernameTextField"].exists
        )
        
        XCTAssertTrue(
            app.secureTextFields["passwordTextField"].exists
        )
       // print("check logs ---->>>", app.debugDescription)
        XCTAssertTrue(
            app.buttons["loginButton"].exists
        )
    }
    
    func testEnterUsernameAndPassword() {
        let usernameField = app.textFields["usernameTextField"]
        let passwordField = app.secureTextFields["passwordTextField"]
        usernameField.tap()
        usernameField.typeText("testuser")
        passwordField.tap()
        passwordField.typeText("Password123")
        XCTAssertEqual(usernameField.value as? String, "testuser")
        XCTAssertTrue(passwordField.exists)
    }
    
    func testLoginButtonCanBeTapped() {
        let loginButton = app.buttons["loginButton"]
        XCTAssertTrue(loginButton.exists)
        XCTAssertTrue(loginButton.isEnabled)
        
        loginButton.tap()
    }    
}
