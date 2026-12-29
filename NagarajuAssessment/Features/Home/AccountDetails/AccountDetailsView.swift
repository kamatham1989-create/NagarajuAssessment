//
//  AccountDetailsView.swift
//  NagarajuAssessment
//
//  Created by Raju on 29/12/26.
//

import SwiftUI

struct AccountDetailsView: View {
    @Binding var path: NavigationPath
    @StateObject var viewModel = AccountDetailsViewModel()

    
    var body: some View {
        mainView
    }

    
    var mainView: some View {
        VStack(alignment: .leading, spacing: 0) {
            TopHeaderView(showLeftBtn: true, title: "Account Details", onTapLefttBtn: {
                path.pop()
            })

            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    detailsSectionCard
                }
                .padding()
            }
            .background(Color(.appBg))
        }
            
    }
    

        private var detailsSectionCard: some View {
            VStack(spacing: 0) {
                detailRow(label: "Account Holder", value: AppManager.shared.loginUser?.name ?? "abc")
                Divider().padding(.leading, 16)
                detailRow(label: "Account ID", value: "#000\(viewModel.selectedAccount?.id ?? 0)")
                Divider().padding(.leading, 16)
                detailRow(label: "Account Type", value: viewModel.selectedAccount?.accountType ?? "")
                Divider().padding(.leading, 16)
                detailRow(label: "Account Number",
                          value: viewModel.selectedAccount?.accountNumber ?? "12342".maskedNumber())
                Divider().padding(.leading, 16)
                detailRow(label: "Available Balance",
                          value: viewModel.selectedAccount?.balance ?? "")
            }
            .background(Color.appBg)
            .clipShape(RoundedRectangle(cornerRadius: 14))
            .overlay(
                RoundedRectangle(cornerRadius: 14)
                    .stroke(Color(.separator), lineWidth: 0.75)
            )
        }

        private func detailRow(label: String, value: String) -> some View {
            HStack {
                Text(label)
                    .customFont(.regular, 14)
                    .foregroundStyle(.secondary)
                Spacer()
                Text(value)
                    .customFont(.medium, 15)
                    .foregroundStyle(.primary)
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 14)
        }

}


#Preview {
    AccountDetailsView(path: .constant(NavigationPath()))
}
