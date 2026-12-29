//
//  CardsTabView.swift
//  NagarajuAssessment
//
//  Created by Raju on 28/12/26.
//

import SwiftUI

struct CardsTabView: View {
    @Binding var path: NavigationPath
    @StateObject var viewModel: CardsTabViewModel  = .init(mockcards: [])
    
    var body: some View {
        contentView
    }
    
    var contentView: some View {
        VStack {
            TopHeaderView(title: "Cards")
            if viewModel.cards.isEmpty {
                noDataView
            } else {
                ScrollView {
                    ForEach(Array(viewModel.cards.enumerated()), id: \.element.id) { index, account in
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
                            
                        }
                        .padding()
                        .background(index.cardBackgroundColor)
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                        .overlay(
                            RoundedRectangle(cornerRadius: 10)
                                .stroke(Color(.separator), lineWidth: 0.75)
                        )
                    }.padding()
                }
            }

            
            Spacer()
        }.refreshable {
            viewModel.loadMockCards()
        }
    }
    
    var noDataView: some View {
        VStack(alignment: .center, spacing: 16) {
            Text("No cards found")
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
}

#Preview {
    CardsTabView(path: .constant(NavigationPath()), viewModel: CardsTabViewModel(mockcards: []))
}
