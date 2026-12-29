//
//  CustomTabBarContainerView.swift
//  NagarajuAssessment
//
//  Created by Raju on 28/12/26.
//

import SwiftUI

struct CustomTabBarContainerView<Content:View>: View {
    
    @Binding var selection: TabItem
    let content: Content
    private var tabBarHeight = 44.0
    @State private var tabs: [TabItem] = []
    
    init(selection: Binding<TabItem>, @ViewBuilder content: () -> Content) {
        self._selection = selection
        self.content = content()
    }
    
    var body: some View {
        ZStack(alignment: .bottom) {
            content
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .ignoresSafeArea()
            
            CustomTabBarView(tabs: tabs, selection: $selection, localSelection: selection)
                .frame(height: AppManager.shared.hasNotch ? tabBarHeight : tabBarHeight + 22.0)
            
        }
        .onPreferenceChange(TabItemPreferenceKey.self, perform: { value in
            self.tabs = value
        })
    }
}
