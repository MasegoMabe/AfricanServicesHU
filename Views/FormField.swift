//
//  FormField.swift
//  AfricanServicesHU
//
//  Created by Masego Mabe on 2026. 02. 11..
//

import SwiftUI

struct FormField: View {
    let icon: String
    let label: String
    @Binding var text: String
    var isSecure: Bool = false
    var keyboardType: UIKeyboardType = .default
    var placeholder: String = ""
    
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            
            if !label.isEmpty {
                Text(label)
                    .font(.subheadline)
                    .fontWeight(.medium)
                    .foregroundColor(.africaBrown)
            }
            
            HStack {
                Image(systemName: icon)
                    .foregroundColor(.africaGreen)
                    .frame(width: 20)
                
                if isSecure {
                    SecureField(placeholder, text: $text)
                } else {
                    TextField(placeholder, text: $text)
                        .keyboardType(keyboardType)
                        .autocapitalization(keyboardType == .emailAddress ? .none : .words)
                }
            }
            .padding()
            .background(Color.white)
            .cornerRadius(12)
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(Color.africaGold.opacity(0.5), lineWidth: 1)
            )
        }
    }
}

