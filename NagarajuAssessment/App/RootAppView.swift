//
//  RootAppView.swift
//  NagarajuAssessment
//
//  Created by Raju on 28/12/26.
//

import SwiftUI
import Combine

struct RootAppView: View {
    @EnvironmentObject var rootManager: AppRootManager
    @EnvironmentObject var tabRouter: TabRouter

    var body: some View {
        ZStack {
            if rootManager.isLaunching {
                launchView
            } else {
                switch rootManager.rootView {
                    case .login:
                        LoginView()
                        
                    case .homeTab:
                        CustomTabView(tabSelection: .home, tabRouter: tabRouter)
                    case .paymentsTab:
                        CustomTabView(tabSelection: .payments, tabRouter: tabRouter)
                    case .cardsTab:
                        CustomTabView(tabSelection: .cards, tabRouter: tabRouter)
                    case .profileTab:
                        CustomTabView(tabSelection: .profile, tabRouter: tabRouter)
                }
            }
        }
    }
    
    var launchView: some View {
        NavigationStack {
            LaunchView()
        }
        .navigationBarBackButtonHidden()
    }
}

#Preview {
    RootAppView()
}
