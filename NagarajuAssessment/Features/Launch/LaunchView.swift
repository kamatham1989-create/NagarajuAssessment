//
//  LaunchView.swift
//  NagarajuAssessment
//
//  Created by Raju on 28/12/26.
//

import SwiftUI

struct LaunchView: View {
    @EnvironmentObject var rootManager: AppRootManager
    
    @StateObject var viewModel = LaunchViewModel()
    
    var body: some View {
        mainView
            .onAppear {
                DispatchQueue.main.asyncAfter(deadline: .now()+1.0) {
                    if UserStorage.getUser() == nil {
                        rootManager.rootView = .login
                    } else {
                        rootManager.rootView = .homeTab
                    }
                    rootManager.isLaunching = false
                }
                
                // Reseting the user session for UITest
                if CommandLine.arguments.contains("-resetSession") {
                    UserStorage.clear()
                    AppManager.shared.loginUser = nil
                    rootManager.rootView = .login
                }
            }
    }
    
    var mainView: some View {
        VStack(alignment: .center) {
            Spacer()
            Text("Welcome to")
                .customFont(.regular, 30)
            Text("Apple Bank")
                .customFont(.bold, 30)
            Image("apple_logo")
                .resizable()
                .scaledToFit()
                .frame(maxWidth: .infinity)
                .padding(.horizontal, 40)
            Text("Welcome to")
                .customFont(.regular, 30)
                .opacity(0)
            Text("Apple Bank")
                .customFont(.bold, 30)
                .opacity(0)
            Spacer()
        }
    }
}

#Preview {
    LaunchView()
}
