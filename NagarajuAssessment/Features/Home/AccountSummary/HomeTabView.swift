//
//  HomeTabView.swift
//  NagarajuAssessment
//
//  Created by Raju on 28/12/26.
//

import SwiftUI

struct HomeTabView: View {
    @Binding var path: NavigationPath
    @StateObject var viewModel = HomeTabViewModel(network: APIManager())
    
    var body: some View {
        mainView
            .loadingOverlay(isLoading: viewModel.isLoading)
            .toastModifier(isShowing: $viewModel.showToast, toastData: viewModel.toastData)
            .task {
                await viewModel.getUsers()
            }
    }
    
    var mainView: some View {
        VStack {
            TopHeaderView(title: "Account summary")
            if let user = viewModel.firstUser {
                loadedView(user: user,
                           accounts: viewModel.mockAccounts)
            }
            Spacer()
        }
        
    }
    
    private func loadedView(user: UserModel, accounts: [BankAccount]) -> some View {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
    
                    VStack(alignment: .leading, spacing: 6) {
                        if let name = user.name {
                            Text("Welcome back, \(name)")
                                .customFont(.bold, 24)
                        }

                        if let username = user.username {
                            Text("@\(username)")
                                .customFont(.medium, 15)
                                .foregroundStyle(.secondary)
                        }

                        if let email = user.email {
                            Text(email)
                                .customFont(.regular, 15)
                                .foregroundStyle(.secondary)
                        }
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding()
                    .background(Color(.secondarySystemBackground))
                    .clipShape(RoundedRectangle(cornerRadius: 12))


                    VStack(alignment: .leading, spacing: 10) {
                        Text("Accounts")
                            .customFont(.semibold, 18)

                        ForEach(Array(accounts.enumerated()), id: \.element.id) { index, account in
                            HStack {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(account.accountType)
                                        .customFont(.medium, 16)
                                    Text(account.accountNumber.maskedNumber(visibleLastDigits: 4))
                                        .customFont(.regular, 14)
                                        .foregroundStyle(.secondary)
                                }

                                Spacer()

                                Text(account.balance)
                                    .customFont(.semibold, 16)
                                
                                Image(systemName: "chevron.right")
                                    .customFont(.medium, 16)
                                    .foregroundStyle(.appDefault)
                            }
                            .padding()
                            .background(index.cardBackgroundColor)
                            .clipShape(RoundedRectangle(cornerRadius: 10))
                            .overlay(
                                RoundedRectangle(cornerRadius: 10)
                                    .stroke(Color(.separator), lineWidth: 0.75)
                            )
                            .onTapGesture {
                                path.push(screen: .accountDetails(account: account))
                            }
                        }
                    }
                }
                .padding()
                .padding(.bottom, 40)
            }
            .refreshable {
                await viewModel.getUsers()
            }
    }

}

//#Preview {
//    HomeTabView(path: .constant(NavigationPath()), viewModel: HomeTabViewModel())
//}
