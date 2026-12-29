//
//  TabItemPreferenceKey.swift
//  NagarajuAssessment
//
//  Created by Raju on 28/12/26.
//

import Foundation
import SwiftUI

struct TabItemPreferenceKey:PreferenceKey {
    
    static var defaultValue: [TabItem] = []
    
    static func reduce(value: inout [TabItem], nextValue: () -> [TabItem]) {
        value += nextValue()
    }
}


struct TabItemViewModifier:ViewModifier {
    
    let tab: TabItem
    @Binding var selection: TabItem
    
    func body(content: Content) -> some View {
        content
            .opacity(selection == tab ? 1.0 : 0.0)
            .preference(key: TabItemPreferenceKey.self, value: [tab])
    }
}


struct TabBarItemViewModiferWithOnAppear: ViewModifier {
    
    let tab: TabItem
    @Binding var selection: TabItem
    
    @ViewBuilder func body(content: Content) -> some View {
        if selection == tab {
            content
                .opacity(1)
                .preference(key: TabItemPreferenceKey.self, value: [tab])
        } else {
            Text("")
                .opacity(0)
                .preference(key: TabItemPreferenceKey.self, value: [tab])
        }
    }
    
}

extension View {
    
    func tabBarItem(tab: TabItem, selection: Binding<TabItem>) -> some View {
        modifier(TabBarItemViewModiferWithOnAppear(tab: tab, selection: selection))
    }
    
}
