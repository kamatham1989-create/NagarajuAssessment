//
//  CustomInputField.swift
//  NagarajuAssessment
//
//  Created by Raju on 28/12/26.
//

import SwiftUI

enum InputFieldType {
    case username
    case password
}

struct CustomInputField: View {

    let title: String
    let placeholder: String

    @Binding var text: String

    let type: InputFieldType

    var errorMessage: String? = nil
    let accessibilityText: String

    @State private var isPasswordVisible = false

    var body: some View {

        VStack(alignment: .leading, spacing: 4) {

            Text(title)
                .customFont(.medium, 14)
                .foregroundStyle(.appDefault)

            HStack(spacing: 12) {

                Group {

                    if type == .password && !isPasswordVisible {

                        SecureField(placeholder, text: $text)
                            .accessibilityIdentifier(accessibilityText)

                    } else {

                        TextField(placeholder, text: $text)
                            .accessibilityIdentifier(accessibilityText)
                    }
                }
                .customFont(.regular, 15)
                .foregroundStyle(.appDefault)
                .keyboardType(
                    type == .username ? .default : .default
                )
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()

                if type == .password {

                    Button {

                        isPasswordVisible.toggle()

                    } label: {

                        Image(
                            systemName: isPasswordVisible
                            ? "eye"
                            : "eye.slash"
                        )
                        .font(.system(size: 22))
                        .foregroundStyle(.gray)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.horizontal, 16)
            .frame(height: 48)
            .background(Color.appBg)
            .overlay {

                RoundedRectangle(cornerRadius: 8)
                    .stroke(
                        errorMessage == nil
                        ? Color.gray.opacity(0.6)
                        : Color.red,
                        lineWidth: 1.3
                    )
            }

            if let errorMessage = errorMessage {

                Text(errorMessage)
                    .customFont(.regular, 12)
                    .foregroundStyle(.red)
            }
        }
        .animation(.easeInOut(duration: 0.2), value: errorMessage)
    }
}



