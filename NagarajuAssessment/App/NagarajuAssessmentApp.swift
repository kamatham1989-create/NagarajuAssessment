//
//  NagarajuAssessmentApp.swift
//  NagarajuAssessment
//
//  Created by Raju on 28/12/26.
//

import SwiftUI

@main
struct NagarajuAssessmentApp: App {
    @StateObject var rootManager = AppRootManager()
    @StateObject var appGlobals = AppGlobals()
    @StateObject var tabRouter = TabRouter()
    
    var body: some Scene {
        WindowGroup {
            RootAppView()
                .environmentObject(rootManager)
                .environmentObject(appGlobals)
                .environmentObject(tabRouter)
        }
    }
}
