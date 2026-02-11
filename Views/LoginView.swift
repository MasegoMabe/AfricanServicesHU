//
//  LoginView.swift
//  AfricanServicesHU
//
//  Created by Masego Mabe on 2026. 02. 09..
//

import SwiftUI

struct LoginView: View {
    @State private var email = ""
    @State private var password = ""
    @State private var showForgotPassword = false
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        ZStack {
            Color.africaGold.opacity(0.05)
                .ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: 30) {
                    // Header
                    VStack(spacing: 15) {
                        ZStack {
                            Circle()
                                .fill(Color.africaGreen.opacity(0.1))
                                .frame(width: 90, height: 90)
                            
                            AfricaShape()
                                .fill(
                                    LinearGradient(
                                        colors: [.africaGreen, .africaGold],
                                        startPoint: .top,
                                        endPoint: .bottom
                                    )
                                )
                                .frame(width: 60, height: 60)
                                .overlay(
                                    Image(systemName: "person.fill")
                                        .font(.caption)
                                        .foregroundColor(.white)
                                        .offset(y: -5)
                                )
                        }
                        
                        VStack(spacing: 8) {
                            Text("Welcome Back")
                                .font(.largeTitle)
                                .fontWeight(.bold)
                                .foregroundColor(.africaBrown)
                            
                            Text("Sign in to continue to African Services Hub")
                                .foregroundColor(.africaGreen)
                                .font(.subheadline)
                        }
                    }
                    .padding(.top, 30)
                    
                    // Form
                    VStack(spacing: 20) {
                        HStack {
                            Image(systemName: "envelope.fill")
                                .foregroundColor(.africaGreen)
                            TextField("Email address", text: $email)
                                .textFieldStyle(PlainTextFieldStyle())
                                .keyboardType(.emailAddress)
                                .autocapitalization(.none)
                        }
                        .padding()
                        .background(Color.white)
                        .cornerRadius(12)
                        .overlay(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(Color.africaGold.opacity(0.5), lineWidth: 1)
                        )
                        
                        HStack {
                            Image(systemName: "lock.fill")
                                .foregroundColor(.africaGreen)
                            SecureField("Password", text: $password)
                                .textFieldStyle(PlainTextFieldStyle())
                            
                            Button("Forgot?") {
                                showForgotPassword = true
                            }
                            .font(.caption)
                            .fontWeight(.medium)
                            .foregroundColor(.africaGold)
                        }
                        .padding()
                        .background(Color.white)
                        .cornerRadius(12)
                        .overlay(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(Color.africaGold.opacity(0.5), lineWidth: 1)
                        )
                    }
                    .padding(.horizontal)
                    
                    // Login Button
                    Button(action: login) {
                        HStack {
                            Image(systemName: "arrow.right")
                            Text("Login")
                        }
                        .fontWeight(.bold)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(
                            LinearGradient(
                                colors: [.africaGreen, .africaGreen.opacity(0.8)],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .foregroundColor(.white)
                        .cornerRadius(12)
                        .shadow(color: .africaGreen.opacity(0.3), radius: 5, x: 0, y: 3)
                    }
                    .padding(.horizontal)
                    
                    // Divider
                    HStack {
                        Rectangle()
                            .frame(height: 1)
                            .foregroundColor(.africaGold.opacity(0.3))
                        Text("Or continue with")
                            .font(.caption)
                            .foregroundColor(.africaBrown)
                            .padding(.horizontal, 8)
                        Rectangle()
                            .frame(height: 1)
                            .foregroundColor(.africaGold.opacity(0.3))
                    }
                    .padding(.horizontal)
                    
                    // Social Login
                    HStack(spacing: 15) {
                        Button(action: {}) {
                            HStack {
                                Image(systemName: "applelogo")
                                Text("Apple")
                            }
                            .fontWeight(.medium)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.africaBrown)
                            .foregroundColor(.africaGold)
                            .cornerRadius(12)
                        }
                        
                        Button(action: {}) {
                            HStack {
                                Image(systemName: "g.circle.fill")
                                Text("Google")
                            }
                            .fontWeight(.medium)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.white)
                            .foregroundColor(.africaBrown)
                            .cornerRadius(12)
                            .overlay(
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(Color.africaGold, lineWidth: 1)
                            )
                        }
                    }
                    .padding(.horizontal)
                    
                    Spacer()
                    
                    // Sign Up Link
                    HStack {
                        Text("Don't have an account?")
                            .foregroundColor(.africaBrown)
                        Button("Sign up") {
                            dismiss()
                        }
                        .fontWeight(.bold)
                        .foregroundColor(.africaGreen)
                    }
                    .font(.callout)
                    .padding(.bottom, 30)
                }
            }
        }
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                Button(action: { dismiss() }) {
                    HStack(spacing: 4) {
                        Image(systemName: "chevron.left")
                            .font(.caption.weight(.bold))
                        Text("Back")
                            .font(.callout)
                    }
                    .foregroundColor(.africaGreen)
                }
            }
        }
        .sheet(isPresented: $showForgotPassword) {
            ForgotPasswordView()
        }
    }
    
    private func login() {
        print("Logging in with email: \(email)")
    }
}

struct ForgotPasswordView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var email = ""
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.africaGold.opacity(0.05)
                    .ignoresSafeArea()
                
                VStack(spacing: 25) {
                    VStack(spacing: 10) {
                        ZStack {
                            Circle()
                                .fill(Color.africaRed.opacity(0.1))
                                .frame(width: 70, height: 70)
                            
                            Image(systemName: "key.fill")
                                .font(.title)
                                .foregroundColor(.africaRed)
                        }
                        
                        Text("Reset Password")
                            .font(.title2)
                            .fontWeight(.bold)
                            .foregroundColor(.africaBrown)
                        
                        Text("Enter your email and we'll send you a reset link.")
                            .multilineTextAlignment(.center)
                            .foregroundColor(.africaGreen)
                            .padding(.horizontal)
                            .font(.subheadline)
                    }
                    
                    HStack {
                        Image(systemName: "envelope.fill")
                            .foregroundColor(.africaGreen)
                        TextField("Email", text: $email)
                            .textFieldStyle(PlainTextFieldStyle())
                            .keyboardType(.emailAddress)
                            .autocapitalization(.none)
                    }
                    .padding()
                    .background(Color.white)
                    .cornerRadius(12)
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(Color.africaGold, lineWidth: 1)
                    )
                    .padding(.horizontal)
                    
                    Button(action: {
                        dismiss()
                    }) {
                        Text("Send Reset Link")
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
                    
                    Spacer()
                }
                .padding(.top, 30)
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                    .fontWeight(.bold)
                    .foregroundColor(.africaGreen)
                }
            }
        }
    }
}

struct LoginView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationStack {
            LoginView()
        }
    }
}
