////
////  RoleSelectionView.swift
////  AfricanServicesHU
////
////  Created by Masego Mabe on 2026. 02. 09..
////
import SwiftUI

struct RoleSelectionView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var selectedRole: UserRole? = nil

    // Internal navigation
    @State private var navigateToProvider = false
    @State private var navigateToServiceHome = false

    // Keep this for compatibility (RegisterView calls RoleSelectionView { ... })
    let onRoleSelected: (UserRole) -> Void

    var body: some View {
        ZStack {
            Color(.systemGray6).ignoresSafeArea()

            VStack(spacing: 0) {
                VStack(spacing: 12) {
                    Text("How will you use the app?")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(.africaBrown)
                        .multilineTextAlignment(.center)

                    Text("Choose your primary role. You can change this later.")
                        .foregroundColor(.africaGreen)
                        .multilineTextAlignment(.center)
                }
                .padding(.top, 30)
                .padding(.horizontal)
                .padding(.bottom, 30)

                VStack(spacing: 20) {
                    RoleCard(
                        title: "Service User",
                        description: "Find and book services",
                        icon: "person.fill",
                        color: .blue,
                        isSelected: selectedRole == .serviceUser
                    ) { selectedRole = .serviceUser }

                    RoleCard(
                        title: "Service Provider",
                        description: "Offer and manage services",
                        icon: "briefcase.fill",
                        color: .green,
                        isSelected: selectedRole == .serviceProvider
                    ) { selectedRole = .serviceProvider }
                }
                .padding(.horizontal)

                .padding(.horizontal)

                // Info Box
                VStack(alignment: .leading, spacing: 10) {

                    if selectedRole == .serviceProvider {

                        Text("For Service Providers:")
                            .font(.headline)
                            .foregroundColor(.africaBrown)

                        Text("""
Register your business and start receiving bookings.
You will:
• Choose your service category
• Add business details
• Receive client requests
• Manage bookings
""")
                        .font(.subheadline)
                        .foregroundColor(.africaGreen)

                    } else if selectedRole == .serviceUser {

                        Text("Browse services like:")
                            .font(.headline)
                            .foregroundColor(.africaBrown)

                        Text("""
• Nail Technicians
• Hair Stylists
• Makeup Artists
• Childcare Providers
• Cleaners
• Photographers
• Caterers
Book trusted professionals near you.
""")
                        .font(.subheadline)
                        .foregroundColor(.africaGreen)
                    }

                }
                .padding()
                .background(Color.africaGold.opacity(0.1))
                .cornerRadius(12)
                .padding(.horizontal)
                .padding(.top, 20)

                Spacer()

                Button(action: continueAction) {
                    Text(selectedRole == .serviceProvider ? "Continue to Business Details" : "Complete Registration")
                        .fontWeight(.semibold)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(selectedRole == nil ? Color.gray : Color.africaGreen)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                }
                .disabled(selectedRole == nil)
                .padding(.horizontal)
                .padding(.bottom, 30)
            }
        }
        .navigationDestination(isPresented: $navigateToProvider) {
            ProviderRegistrationView()
        }
        .navigationDestination(isPresented: $navigateToServiceHome) {
            ServiceUserHomeView()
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
    }

    private func continueAction() {
        guard let role = selectedRole else { return }
        onRoleSelected(role) // optional (keeps your flow consistent)

        if role == .serviceProvider {
            navigateToProvider = true
        } else {
            navigateToServiceHome = true
        }
    }
}

// Role card
struct RoleCard: View {
    let title: String
    let description: String
    let icon: String
    let color: Color
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 20) {
                Image(systemName: icon)
                    .font(.title)
                    .foregroundColor(color)
                    .frame(width: 50, height: 50)
                    .background(color.opacity(0.1))
                    .cornerRadius(25)

                VStack(alignment: .leading, spacing: 4) {
                    Text(title)
                        .font(.headline)
                        .foregroundColor(.primary)
                    Text(description)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }

                Spacer()

                if isSelected {
                    Image(systemName: "checkmark.circle.fill")
                        .font(.title2)
                        .foregroundColor(color)
                }
            }
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(isSelected ? color : Color.gray.opacity(0.3), lineWidth: 2)
                    .background(isSelected ? color.opacity(0.05) : Color.gray.opacity(0.02))
            )
            .cornerRadius(12)
        }
    }
}

