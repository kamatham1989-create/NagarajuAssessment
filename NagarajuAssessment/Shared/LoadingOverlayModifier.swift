//
//  LoadingOverlayModifier.swift
//  NagarajuAssessment
//
//  Created by Raju on 28/12/26.
//

import SwiftUI

struct LoadingOverlayModifier: ViewModifier {
    var isLoading: Bool
    var loadingText: String
    
    func body(content: Content) -> some View {
        ZStack {
            content
                .disabled(isLoading)
            
            if isLoading {
                Color.black.opacity(0.5)
                    .edgesIgnoringSafeArea(.all)
                
//                VStack {
//                    VStack {
//                        ProgressView {
//                            Text("Loading...")
//                                .foregroundColor(.appTheme)
//                                .customFont(.regular, 14)
//                        }.tint(.appTheme)
//                        
//                    }.padding()
//                }
                
                VStack(spacing: 12) {
                    ProgressView {
                        Text("Loading...")
                            .customFont(.regular, 14)
                            .foregroundStyle(.appDefault)
                    }
                    .padding(20)
                    .background(Color(.appTheme))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            }
        }
    }
}

extension View {
    func loadingOverlay(isLoading: Bool, loadingText: String? = nil) -> some View {
        var msg = loadingText ?? ""
        if msg.isEmpty {
            msg = "Loading..."
        }
        return self.modifier(LoadingOverlayModifier(isLoading: isLoading, loadingText: msg))
    }
}
