//
//  ProfileTabView.swift
//  NagarajuAssessment
//
//  Created by Raju on 28/12/26.
//

import SwiftUI

struct ProfileTabView: View {
    @EnvironmentObject var rootManager: AppRootManager
    @Binding var path: NavigationPath
    @StateObject var viewModel : ProfileTabViewModel = .init()
    
    var body: some View {
        contentView
            .alert("Logout", isPresented: $viewModel.showLogoutAlert) {
                Button("Cancel", role: .cancel) {}
                Button("Logout", role: .destructive) {
                    performLogout()
                }
            } message: {
                Text("Are you sure you want to logout?")
            }
    }
    
    private func performLogout() {
        AppManager.shared.loginUser = nil
        UserStorage.clear()
        rootManager.rootView = .login
    }
    
    var contentView: some View {
        VStack(spacing: 0) {
            TopHeaderView(title: "Profile", showRightBtn: true) {
                viewModel.showLogoutAlert = true
            }

            if let user = viewModel.user {
                ScrollView {
                    VStack(spacing: 20) {
                        headerCard(for: user)

                        infoSection(title: "Contact Information", rows: [
                            ("Email", user.email),
                            ("Phone", user.phone),
                            ("Website", user.website)
                        ])

                        infoSection(title: "Address", rows: [
                            ("Street", user.address?.street),
                            ("Suite", user.address?.suite),
                            ("City", user.address?.city),
                            ("Zipcode", user.address?.zipcode)
                        ])

                        infoSection(title: "Company", rows: [
                            ("Company", user.company?.name),
                            ("Catchphrase", user.company?.catchPhrase),
                            ("Focus", user.company?.bs)
                        ])
                    }
                    .padding()
                    .padding(.bottom, 40)
                }
            } else {
                noDataView
            }
        }
    }

        private func headerCard(for user: UserModel) -> some View {
            VStack(spacing: 10) {
                Text(initials(from: user.name))
                    .customFont(.bold, 24)
                    .foregroundStyle(.appDefault)
                    .frame(width: 72, height: 72)
                    .background(Color.appTheme)
                    .clipShape(Circle())

                if let name = user.name {
                    Text(name)
                        .customFont(.bold, 22)
                }

                if let username = user.username {
                    Text("@\(username)")
                        .customFont(.medium, 15)
                        .foregroundStyle(.secondary)
                }
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 24)
            .padding(.horizontal)
            .background(Color(.secondarySystemBackground))
            .clipShape(RoundedRectangle(cornerRadius: 14))
        }

        private func infoSection(title: String, rows: [(label: String, value: String?)]) -> some View {
            VStack(alignment: .leading, spacing: 10) {
                Text(title)
                    .customFont(.semibold, 16)
                    .foregroundStyle(.secondary)
                    .padding(.horizontal, 4)

                VStack(spacing: 0) {
                    ForEach(Array(rows.enumerated()), id: \.offset) { index, row in
                        if let value = row.value, !value.isEmpty {
                            HStack(alignment: .top, spacing: 12) {
                                Text(row.label)
                                    .customFont(.medium, 15)
                                    .foregroundStyle(.secondary)
                                    .frame(width: 105, alignment: .leading)

                                Text(value)
                                    .customFont(.regular, 15)
                                    .frame(maxWidth: .infinity, alignment: .trailing)
                                    .multilineTextAlignment(.trailing)
                            }
                            .padding(.horizontal, 16)
                            .padding(.vertical, 14)

                            if index < rows.count - 1 {
                                Divider()
                                    .padding(.leading, 16)
                            }
                        }
                    }
                }
                .background(Color(.secondarySystemBackground))
                .clipShape(RoundedRectangle(cornerRadius: 12))
            }
        }

        private var noDataView: some View {
            VStack(spacing: 12) {

                Text("No user profile available")
                    .customFont(.semibold, 18)

                Text("Sign in or refresh the home tab to load customer details.")
                    .customFont(.regular, 14)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
            }
            .padding()
            .background(Color(.systemBackground))
            .clipShape(RoundedRectangle(cornerRadius: 10))
            .overlay(
                RoundedRectangle(cornerRadius: 10)
                    .stroke(Color(.separator), lineWidth: 0.75)
            ).padding(.top, 80)
        }

        private func initials(from name: String?) -> String {
            let parts = (name ?? "")
                .split(separator: " ")
                .prefix(2)
                .compactMap(\.first)
            return parts.isEmpty ? "U" : String(parts).uppercased()
        }
}

#Preview {
    ProfileTabView(path: .constant(NavigationPath()), viewModel: ProfileTabViewModel())
}
