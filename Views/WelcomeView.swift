//
//  ContentView.swift
//  AfricanServicesHU
//
//  Created by Masego Mabe on 2026. 02. 09..
//

import SwiftUI

struct WelcomeView: View {
    @State private var showLogin = false
    @State private var showRegister = false
    
    var body: some View {
        NavigationStack {
            ZStack {
                // African sunset background
                LinearGradient(
                    colors: [
                        Color(red: 0.8, green: 0.4, blue: 0.1),    // Dark orange
                        Color(red: 0.9, green: 0.6, blue: 0.2),    // Orange
                        Color(red: 0.95, green: 0.8, blue: 0.3)    // Light gold
                    ],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .ignoresSafeArea()
                
                VStack(spacing: 30) {
                    Spacer()
                    
                    // African Map Icon
                    ZStack {
                        // Background circle
                        Circle()
                            .fill(
                                RadialGradient(
                                    gradient: Gradient(colors: [
                                        Color.africaGreen.opacity(0.3),
                                        Color.africaGold.opacity(0.1)
                                    ]),
                                    center: .center,
                                    startRadius: 5,
                                    endRadius: 60
                                )
                            )
                            .frame(width: 140, height: 140)
                        
                        // Map shape
                        AfricaShape()
                            .fill(
                                LinearGradient(
                                    colors: [.africaGreen, .africaGold],
                                    startPoint: .top,
                                    endPoint: .bottom
                                )
                            )
                            .frame(width: 100, height: 100)
                            .shadow(color: .africaBrown.opacity(0.3), radius: 5, x: 0, y: 2)
                        
                        // Compass icon overlay
                        Image(systemName: "location.fill")
                            .font(.caption)
                            .foregroundColor(.africaRed)
                            .offset(x: 20, y: -20)
                    }
                    
                    // App Title
                    VStack(spacing: 5) {
                        Text("AFRICAN")
                            .font(.system(size: 32, weight: .black, design: .rounded))
                            .foregroundColor(.africaGreen)
                        
                        Text("SERVICES HUB")
                            .font(.system(size: 24, weight: .bold, design: .rounded))
                            .foregroundColor(.africaBrown)
                    }
                    
                    // Tagline
                    VStack(spacing: 15) {
                        Text("Connecting Africa through trusted services")
                            .font(.headline)
                            .foregroundColor(.white)
                            .multilineTextAlignment(.center)
                            .shadow(color: .black.opacity(0.2), radius: 1, x: 0, y: 1)
                        
                        Divider()
                            .frame(width: 100)
                            .background(Color.africaGold)
                    }
                    .padding(.horizontal, 40)
                    
                    Spacer()
                    
                    // Buttons with African colors
                    VStack(spacing: 20) {
                        // Login Button (Green like African vegetation)
                        Button(action: { showLogin = true }) {
                            HStack {
                                Image(systemName: "person.fill")
                                Text("Login")
                            }
                            .fontWeight(.bold)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(
                                Capsule()
                                    .fill(Color.africaGreen.gradient)
                                    .shadow(color: .black.opacity(0.1), radius: 5, x: 0, y: 2)
                            )
                            .foregroundColor(.white)
                        }
                        
                        // Register Button (Gold like African sun)
                        Button(action: { showRegister = true }) {
                            HStack {
                                Image(systemName: "person.badge.plus")
                                Text("Create Account")
                            }
                            .fontWeight(.bold)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(
                                Capsule()
                                    .fill(Color.africaGold.gradient)
                                    .shadow(color: .black.opacity(0.1), radius: 5, x: 0, y: 2)
                            )
                            .foregroundColor(.africaBrown)
                        }
                        
                        // Footer text
                        Text("By continuing, you agree to our Terms & Privacy Policy")
                            .font(.caption)
                            .foregroundColor(.white.opacity(0.8))
                            .multilineTextAlignment(.center)
                            .padding(.top, 10)
                    }
                    .padding(.horizontal, 30)
                    .padding(.bottom, 40)
                }
            }
            .navigationDestination(isPresented: $showLogin) {
                LoginView()
            }
            .navigationDestination(isPresented: $showRegister) {
                RegisterView()
            }
        }
    }
}

struct WelcomeView_Previews: PreviewProvider {
    static var previews: some View {
        WelcomeView()
    }
}
