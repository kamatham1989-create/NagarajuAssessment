//
//  UIView+Extension.swift
//  NagarajuAssessment
//
//  Created by Raju on 28/12/26.
//

import SwiftUI

extension View {
    
    func hideNavBar() -> some View {
        return self
            .toolbar(.hidden, for: .navigationBar)
            .navigationBarHidden(true)
            .navigationBarBackButtonHidden()
            .navigationTitle("")
    }
}
