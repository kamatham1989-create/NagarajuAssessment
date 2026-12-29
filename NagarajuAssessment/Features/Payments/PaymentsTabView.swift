//
//  PaymentsTabView.swift
//  NagarajuAssessment
//
//  Created by Raju on 28/12/26.
//

import SwiftUI

struct PaymentsTabView: View {
    @Binding var path: NavigationPath
    @StateObject var viewModel : PaymentsTabViewModel = .init(mockPayments: [])
    
    var body: some View {
        contentView
            .loadingOverlay(isLoading: viewModel.isLoading)
            .toastModifier(isShowing: $viewModel.showToast, toastData: viewModel.toastData)
    }
    
    
    var contentView: some View {
        VStack {
            TopHeaderView(title: "Payments")
            if viewModel.payments.isEmpty {
                noDataView
            } else {
                ScrollView {
                    VStack(alignment: .leading, spacing: 12) {
                        ForEach(Array(viewModel.payments.enumerated()), id: \.element.id) { index, payment in
                            paymentRow(payment, index: index)
                        }
                    }
                    .padding()
                }
            }
            Spacer()
        }.refreshable {
            viewModel.loadMockPayments()
        }
    }
    
    var noDataView: some View {
        VStack(alignment: .center, spacing: 16) {
            Text("No payments found")
                .customFont(.semibold, 16)
            Text("pull down to refresh...")
                .customFont(.regular, 14)
                .foregroundStyle(.secondary)
        }
        .padding()
        .background(Color(.systemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 10))
        .overlay(
            RoundedRectangle(cornerRadius: 10)
                .stroke(Color(.separator), lineWidth: 0.75)
        )
    }
    
    private func paymentRow(_ payment: PaymentModel, index: Int) -> some View {

                HStack(spacing: 12) {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(payment.title)
                            .customFont(.semibold, 16)
                            .foregroundStyle(.primary)

                        Text("\(payment.referenceNumber.maskedNumber(visibleLastDigits: 4)) • \(payment.dateLabel)")
                            .customFont(.regular, 13)
                            .foregroundStyle(.secondary)
                    }

                    Spacer()

                    VStack(alignment: .trailing, spacing: 4) {
                        Text(payment.amount)
                            .customFont(.semibold, 16)
                            .foregroundStyle(.primary)

                        Text(payment.status)
                            .customFont(.medium, 12)
                            .foregroundStyle(statusColor(for: payment.status))
                    }

                }
                .padding()
                .background(index.cardBackgroundColor)
                .clipShape(RoundedRectangle(cornerRadius: 10))
                .overlay(
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(Color(.separator), lineWidth: 0.75)
                )
        }
    
    private func statusColor(for status: String) -> Color {
        if status == "completed" {
            return .green
        } else if status == "scheduled" {
            return .blue
        } else {
            return .orange
        }
     }
 
}

#Preview {
    PaymentsTabView(path: .constant(NavigationPath()), viewModel: PaymentsTabViewModel(mockPayments: []))
}
