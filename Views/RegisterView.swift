//
//  RegisterView.swift
//  AfricanServicesHU
//
//  Created by Masego Mabe on 2026. 02. 09..
//

import SwiftUI

struct RegisterView: View {
    @Environment(\.dismiss) private var dismiss
    
    @State private var fullName = ""
    @State private var username = ""
    @State private var email = ""
    @State private var phone = ""
    @State private var password = ""
    @State private var confirmPassword = ""
    
    @State private var showRoleSelection = false
    
    // Validation States
    @State private var fullNameError = false
    @State private var usernameError = false
    @State private var emailError = false
    @State private var phoneError = false
    @State private var passwordError = false
    @State private var confirmPasswordError = false
    @State private var navigateToUserHome = false
    
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color.africaGold.opacity(0.1),
                    Color.africaGreen.opacity(0.1),
                    Color.white
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: 20) {
                    
                    Text("Create Account")
                        .font(.title)
                        .fontWeight(.bold)
                        .foregroundColor(.africaBrown)
                        .padding(.top, 20)
                    
                    VStack(spacing: 14) {
                        
                        ValidatedField(
                            icon: "person.fill",
                            placeholder: "Full Name",
                            text: $fullName,
                            isError: fullNameError,
                            errorMessage: "Full name is required"
                        )
                        
                        ValidatedField(
                            icon: "at",
                            placeholder: "Username (nickname)",
                            text: $username,
                            isError: usernameError,
                            errorMessage: "Username is required"
                        )
                        
                        ValidatedField(
                            icon: "envelope.fill",
                            placeholder: "Email Address",
                            text: $email,
                            keyboardType: .emailAddress,
                            isError: emailError,
                            errorMessage: "Enter a valid email address"
                        )
                        
                        ValidatedField(
                            icon: "phone.fill",
                            placeholder: "Phone Number",
                            text: $phone,
                            keyboardType: .phonePad,
                            isError: phoneError,
                            errorMessage: "Phone number is required"
                        )
                        
                        ValidatedField(
                            icon: "lock.fill",
                            placeholder: "Password",
                            text: $password,
                            isSecure: true,
                            isError: passwordError,
                            errorMessage: "Password must be at least 6 characters"
                        )
                        
                        ValidatedField(
                            icon: "lock.shield.fill",
                            placeholder: "Confirm Password",
                            text: $confirmPassword,
                            isSecure: true,
                            isError: confirmPasswordError,
                            errorMessage: "Passwords do not match"
                        )
                    }
                    .padding(.horizontal)
                    
                    Button(action: register) {
                        HStack {
                            Image(systemName: "arrow.right.circle.fill")
                            Text("Create Account")
                        }
                        .fontWeight(.bold)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(
                            LinearGradient(
                                colors: [.africaRed, .africaOrange],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .foregroundColor(.white)
                        .cornerRadius(12)
                    }
                    .padding(.horizontal)
                    .padding(.top, 10)
                    
                    HStack {
                        Text("Already have an account?")
                            .foregroundColor(.africaBrown)
                        Button("Login") {
                            dismiss()
                        }
                        .fontWeight(.bold)
                        .foregroundColor(.africaGreen)
                    }
                    .font(.callout)
                    .padding(.bottom, 30)
                }
                .padding(.bottom, 40)
            }
            .scrollDismissesKeyboard(.interactively)
        }
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                Button(action: { dismiss() }) {
                    HStack(spacing: 4) {
                        Image(systemName: "chevron.left")
                        Text("Back")
                    }
                    .foregroundColor(.africaGreen)
                }
            }
        }
        .navigationDestination(isPresented: $showRoleSelection) {
            RoleSelectionView { selectedRole in
                if selectedRole == .serviceUser {
                    // close role screen first, then push home
                    showRoleSelection = false
                    DispatchQueue.main.async {
                        navigateToUserHome = true
                    }
                }
            }
        }

        .navigationDestination(isPresented: $navigateToUserHome) {
            ServiceUserHomeView()
        }
    }
    
    private func register() {
        resetErrors()
        
        fullNameError = fullName.trimmingCharacters(in: .whitespaces).isEmpty
        usernameError = username.trimmingCharacters(in: .whitespaces).isEmpty
        emailError = !isValidEmail(email)
        phoneError = phone.trimmingCharacters(in: .whitespaces).isEmpty
        passwordError = password.count < 6
        confirmPasswordError = confirmPassword != password
        
        if !(fullNameError || usernameError || emailError || phoneError || passwordError || confirmPasswordError) {
            showRoleSelection = true
        }
    }
    
    private func resetErrors() {
        fullNameError = false
        usernameError = false
        emailError = false
        phoneError = false
        passwordError = false
        confirmPasswordError = false
    }
    
    private func isValidEmail(_ email: String) -> Bool {
        let regex = "^[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$"
        return NSPredicate(format: "SELF MATCHES %@", regex).evaluate(with: email)
    }
}

struct ValidatedField: View {
    let icon: String
    let placeholder: String
    @Binding var text: String
    var isSecure: Bool = false
    var keyboardType: UIKeyboardType = .default
    var isError: Bool
    var errorMessage: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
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
                    .stroke(isError ? Color.red : Color.africaGold.opacity(0.5), lineWidth: 1)
            )
            
            if isError {
                Text(errorMessage)
                    .font(.caption2)
                    .foregroundColor(.red)
            }
        }
    }
}
