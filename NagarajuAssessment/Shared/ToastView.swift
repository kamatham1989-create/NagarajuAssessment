//
//  ToastView.swift
//  NagarajuAssessment
//
//  Created by Raju on 28/12/26.
//

import SwiftUI

struct ShowToast {
    var message: String
    var isSmall: Bool = false
    var duration: TimeInterval = 2
}

struct ToastView: View {
    let toast: ShowToast

    var body: some View {
        GeometryReader { geometry in
            VStack {
                Text(toast.message)
                    .foregroundStyle(.white)
                    .customFont(.regular, 16)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 20)
                    .padding(.vertical, toast.isSmall ? 6 : 14)
                    .background(Color.red.opacity(0.8))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                    .frame(maxWidth: min(geometry.size.width - 40, 600))
                    .padding(.top, geometry.safeAreaInsets.top + 30)

                Spacer()
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .ignoresSafeArea(edges: .top)
        }
        .transition(.move(edge: .top).combined(with: .opacity))
    }
}

struct ToastModifier: ViewModifier {
    @Binding var isShowing: Bool
    let toastData: ShowToast

    func body(content: Content) -> some View {
        ZStack {
            content

            if isShowing {
                ToastView(toast: toastData)
                    .task {
                        try? await Task.sleep(for: .seconds(toastData.duration))
                        withAnimation {
                            isShowing = false
                        }
                    }
            }
        }
        .animation(.easeInOut(duration: 0.25), value: isShowing)
    }
}

extension View {
    func toastModifier(isShowing: Binding<Bool>, toastData: ShowToast) -> some View {
        modifier(ToastModifier(isShowing: isShowing, toastData: toastData))
    }
}
