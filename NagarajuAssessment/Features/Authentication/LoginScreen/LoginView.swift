//
//  LoginView.swift
//  NagarajuAssessment
//
//  Created by Raju on 28/12/26.
//

import SwiftUI

struct LoginView: View {
    @EnvironmentObject var rootManager: AppRootManager
    @State private var router = Router()
    @State var viewModel = LoginViewModel()
        
    var body: some View {
        contentView
            .onChange(of: viewModel.isValidCredentials) { _, newValue in
                if newValue {
                    rootManager.rootView = .homeTab
                }
            }

    }
    
    var contentView: some View {
        VStack {
            subHeadersView
            inputFieldsView
            loginButtonView
            Spacer()
        }.frame(maxWidth: .infinity)
         .padding()
    }
    
    var subHeadersView: some View {
        VStack(alignment: .center, spacing: 16) {

            Text(AppConstants.welcome)
                .customFont(.medium, 32)
                .foregroundStyle(.appDefault)

            Text(AppConstants.signContinueText)
                .customFont(.regular, 18)
                .foregroundStyle(.appDefault)
        }.padding(.top, 20)
    }
    
    var inputFieldsView: some View {
        VStack(spacing: 16) {
            CustomInputField(
                title: AppConstants.usernameText,
                placeholder: AppConstants.usernamePlaceHolderText,
                text: $viewModel.username,
                type: .username,
                errorMessage: viewModel.usernameError,
                accessibilityText: "usernameTextField"
            )

            CustomInputField(
                title: AppConstants.passwordText,
                placeholder: AppConstants.passwordPlaceHolderText,
                text: $viewModel.password,
                type: .password,
                errorMessage: viewModel.passwordError,
                accessibilityText: "passwordTextField"
            )
        }
        .padding(.top, 58)
    }
    
    var loginButtonView: some View {
        Button {
            viewModel.validateInputs()
        } label: {
            Text("Login")
                .customFont(.semibold, 20)
                .foregroundStyle(.appBg)
                .frame(maxWidth: .infinity)
                .frame(height: 56)
                .background(.appTheme)
                .clipShape(
                    RoundedRectangle(cornerRadius: 12)
                ) .padding(.top, 45)
        }.accessibilityIdentifier("loginButton")
    }
}

#Preview {
    LoginView()
}
