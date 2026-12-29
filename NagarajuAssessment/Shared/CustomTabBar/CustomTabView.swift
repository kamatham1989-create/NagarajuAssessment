//
//  CustomTabView.swift
//  NagarajuAssessment
//
//  Created by Raju on 28/12/26.
//

import SwiftUI
import Combine

class TabRouter: ObservableObject {
    @Published var tabSelection: TabItem = .home
    @Published var router = Router()
    @Published var canHideBottomBar = false
    @Published var isKeyboardApper = false
}

struct CustomTabView: View {
    
    @State private var selection: String = ""
    @State var tabSelection: TabItem = .home
    @ObservedObject var tabRouter: TabRouter
  
    var body: some View {
        ZStack {
            Group {
                CustomTabBarContainerView(selection: $tabSelection) {
                    ForEach(TabItem.allCases,id: \.self) { tabItem in
                        tabView(tab: tabItem)
                    }
                }
            }
            .onReceive(NotificationCenter.default.publisher(for: .tabSelected), perform: { notification in
                if let tab = notification.object as? TabItem {
                    self.resetNavigationPath(tab: tab)
                }
            })
            .onChange(of: tabRouter.tabSelection) { _, newTab in
                tabSelection = newTab
            }
        }
    }
    
    
    func tabView(tab:TabItem) -> some View {
        
        TabScreenView(tab: tab, selection: $tabSelection) {
            switch tab {
                case .home:
                    NavigationStack (path: $tabRouter.router.homePath) {
                        HomeTabView(path: $tabRouter.router.homePath,
                                    viewModel: HomeTabViewModel(network: APIManager()))
                            .navigationBarBackButtonHidden()
                            .hideNavBar()
                            .navigationDestination(for: Screens.self) { screen in
                                Router.navigateToChildView(screen: screen, path: $tabRouter.router.homePath)
                            }
                    }
                case .payments:
                    NavigationStack (path:$tabRouter.router.paymentsPath) {
                        PaymentsTabView(path: $tabRouter.router.paymentsPath,
                                        viewModel: PaymentsTabViewModel(mockPayments: []))
                            .hideNavBar()
                            .navigationDestination(for: Screens.self) { screen in
                                Router.navigateToChildView(screen: screen, path: $tabRouter.router.paymentsPath)
                            }
                    }
                    
                case .cards:
                    NavigationStack (path:$tabRouter.router.cardsPath) {
                        CardsTabView(path: $tabRouter.router.cardsPath,
                                        viewModel: CardsTabViewModel(mockcards: []))
                        .hideNavBar()
                        .navigationDestination(for: Screens.self) { screen in
                            Router.navigateToChildView(screen: screen, path: $tabRouter.router.cardsPath)
                        }
                    }
                    
                case .profile:
                    NavigationStack (path:$tabRouter.router.profilePath) {
                        ProfileTabView(path: $tabRouter.router.profilePath,
                                        viewModel: ProfileTabViewModel())
                        .hideNavBar()
                        .navigationDestination(for: Screens.self) { screen in
                            Router.navigateToChildView(screen: screen, path: $tabRouter.router.profilePath)
                        }
                    }
            }
        }
    }
    
    func resetNavigationPath(tab: TabItem) {
        switch tab {
            case .home:
                tabRouter.router.homePath.popToRoot()
            case .payments:
                tabRouter.router.paymentsPath.popToRoot()
            case .cards:
                tabRouter.router.cardsPath.popToRoot()
            case .profile:
                tabRouter.router.profilePath.popToRoot()
        }
    }
    
    
    
}


struct TabScreenView<ScreenView:View>:View {
    
    private let tab: TabItem
    @Binding var selection: TabItem
    private let content: ScreenView
    
    init(tab: TabItem, selection:Binding<TabItem>, @ViewBuilder content: () -> ScreenView) {
        self.tab = tab
        self._selection = selection
        self.content = content()
    }
    
    var body: some View {
        content
            .tabBarItem(tab: tab, selection: $selection)
    }
}
