//
//  TopHeaderView.swift
//  NagarajuAssessment
//
//  Created by Raju on 28/12/26.
//

import SwiftUI

struct TopHeaderView: View {
    var showLeftBtn: Bool = false
    var title: String
    var onTapLefttBtn: (() -> Void)? = nil
    var showRightBtn: Bool = false
    var onTapRightBtn: (() -> Void)? = nil
    
    var body: some View {
        VStack(spacing: 16) {
            mainView
        }.frame(maxWidth: .infinity, maxHeight: 82)
            .background(.appTheme)

    }
    
    
    var mainView: some View {
        HStack(spacing: 0){
            if showLeftBtn == true {
                Button {
                    onTapLefttBtn?()
                } label: {
                    Image(systemName: "chevron.left")
                        .font(.system(size: 18, weight: .medium))
                        .foregroundColor(.appDefault)
                        .padding(14)
                        .padding(.leading, 12)
                }
            }

            if showLeftBtn == false && showRightBtn == true {
                Image(systemName: "rectangle.portrait.and.arrow.right")
                    .font(.system(size: 18, weight: .medium))
                    .foregroundColor(.appDefault)
                    .padding(14)
                    .padding(.leading, 12)
                    .opacity(0)
            }
            
            
            Spacer()
            Text(title)
                .customFont(.medium, 20)
                .foregroundColor(.appDefault)
            Spacer()
            
            if showLeftBtn == true &&  showRightBtn == false {
                Image(systemName: "chevron.left")
                    .font(.system(size: 18, weight: .medium))
                    .foregroundColor(.black)
                    .padding(14)
                    .padding(.leading, 12)
                    .opacity(0)
            }
            
            if showRightBtn == true {
                Button {
                    onTapRightBtn?()
                } label: {
                    Image(systemName: "rectangle.portrait.and.arrow.right")
                        .font(.system(size: 18, weight: .medium))
                        .foregroundColor(.appDefault)
                        .padding(14)
                        .padding(.leading, 12)
                }
            }
            
        }
    }
    
  
}

#Preview {
    TopHeaderView(showLeftBtn: true,title: "Profile")
}
