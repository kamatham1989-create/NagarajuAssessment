//
//  CustomTabBarView.swift
//  NagarajuAssessment
//
//  Created by Raju on 28/12/26.
//

import SwiftUI
import Combine

struct CustomTabBarView: View {
    
    let tabs: [TabItem]
    @Binding var selection: TabItem
    @State var localSelection: TabItem
    
    @EnvironmentObject var appGlobals: AppGlobals

    @EnvironmentObject var tabRouter: TabRouter
    
    @State private var isKeyboardVisible = false
    
    
    var body: some View {
        mainView
            .onReceive(Publishers.keyboardPublisher) { isVisible in
                tabRouter.canHideBottomBar = isVisible
                tabRouter.isKeyboardApper = isVisible
            }.onChange(of: selection) { _, newValue in
                withAnimation(.easeInOut) {
                    localSelection = newValue
                    NotificationCenter.default.post(name: .tabSelected, object: newValue)
                }
            }
    }
    
    
    var tabBarView : some View {
        VStack(spacing:0) {
            HStack(spacing:6) {
                ForEach(tabs, id: \.self) { tab in
                    tabView(tab: tab)
                        .onTapGesture {
                            switchToTab(tab: tab)
                        }
                }
            }.background(Color.white)
        }.shadow(color: .black.opacity(0.18), radius: 12, x: 0, y: 4)
    }
    
    
    var mainView : some View {
        VStack {
            if tabRouter.canHideBottomBar == false {
                tabBarView
            } else if tabRouter.isKeyboardApper == true {
                EmptyView()
            } else {
                ZStack {
                    tabBarView
                    Color.black.opacity(0.5).ignoresSafeArea()
                }
            }
        }
    }
}


struct CustomTabBarView_Previews: PreviewProvider {
    
    static let tabs: [TabItem] = [
        .home,.payments,.cards,.profile
    ]
    
    static var previews: some View {
        VStack {
            Spacer()
            CustomTabBarView(tabs: tabs, selection: .constant(tabs.first!), localSelection: tabs.first!)
        }
    }
}

extension CustomTabBarView {
    private func tabView(tab: TabItem) -> some View {
        VStack(spacing: 4) {
            Rectangle().frame(width: 58, height: 4)
                    .foregroundColor(getColor(isLineColor: true,tab: tab))
            
            Spacer().frame(height: 6)
                
                Text(tab.rawValue)
                    .customFont(getFontweight(tab: tab), 14)
                    .foregroundColor(getColor(tab: tab))
            
            Spacer().frame(height: 6)
            
        }
        .frame(maxWidth: .infinity)
        .ignoresSafeArea()
    }
    
    func getFontweight(tab: TabItem) -> AppFont {
        if selection == tab && appGlobals.canHighlightTab {
            return .bold
        } else {
            return .regular
        }
    }
    
    func getColor(isLineColor: Bool = false, tab: TabItem) -> Color {
        if selection == tab && appGlobals.canHighlightTab {
            return .appTheme
        } else {
            return isLineColor ? .clear : .gray
        }
    }
    
//    func getTabBGColor(tab: TabItem) -> Color {
//        if selection == tab && appGlobals.canHighlightTab {
//            return .appTheme
//        } else {
//            return .appBlack
//        }
//    }
    
    private func switchToTab(tab: TabItem) {
        if selection == tab {
            NotificationCenter.default.post(name: .tabSelected, object: tab)
        } else {
            selection = tab
        }
        tabRouter.tabSelection = tab
    }
    
}


extension Publishers {
    static var keyboardPublisher: AnyPublisher<Bool, Never> {
        let willShow = NotificationCenter.default.publisher(for: UIResponder.keyboardWillShowNotification)
            .map { _ in true
            }
        
        let willHide = NotificationCenter.default.publisher(for: UIResponder.keyboardWillHideNotification)
            .map { _ in false }
        
        return MergeMany(willShow, willHide).eraseToAnyPublisher()
    }
}
