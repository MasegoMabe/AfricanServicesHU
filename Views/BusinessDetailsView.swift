//
//  BusinessDetailsView.swift
//  AfricanServicesHU
//
//  Created by [Your Name] on [Date].
//

import SwiftUI

struct BusinessDetailsView: View {
    @Environment(\.dismiss) private var dismiss
    @Binding var registrationData: RegistrationData
    
    let categories = [
        "Construction", "Cleaning", "Electrical", "Plumbing",
        "Catering", "Transport", "Tutoring", "Beauty",
        "Repairs", "Gardening", "IT Services", "Healthcare"
    ]
    
    var body: some View {
        ZStack {
            Color(.systemGray6)
                .ignoresSafeArea()
            
            VStack(spacing: 0) {
                // Header
                VStack(spacing: 15) {
                    ZStack {
                        Circle()
                            .fill(Color.africaGreen.opacity(0.1))
                            .frame(width: 80, height: 80)
                        
                        Image(systemName: "building.2.fill")
                            .font(.title)
                            .foregroundColor(.africaGreen)
                    }
                    
                    VStack(spacing: 8) {
                        Text("Business Details")
                            .font(.title2)
                            .fontWeight(.bold)
                            .foregroundColor(.africaBrown)
                        
                        Text("Tell us about your business")
                            .foregroundColor(.africaGreen)
                            .font(.subheadline)
                    }
                }
                .padding(.top, 30)
                .padding(.bottom, 20)
                
                ScrollView {
                    VStack(spacing: 20) {
                        Text("Step 2 of 2")
                            .font(.caption)
                            .foregroundColor(.africaGreen)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(.horizontal)
                        
                        // Business Name
                        FormField(
                            icon: "building.fill",
                            label: "Business Name",
                            text: $registrationData.businessName,
                            placeholder: "e.g., Johnson's Plumbing Services"
                        )
                        
                        // Service Category
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Service Category")
                                .fontWeight(.medium)
                                .foregroundColor(.africaBrown)
                            
                            Picker("Select Category", selection: $registrationData.serviceCategory) {
                                Text("Select a category").tag("")
                                ForEach(categories, id: \.self) { category in
                                    Text(category).tag(category)
                                }
                            }
                            .pickerStyle(.menu)
                            .padding()
                            .background(Color.white)
                            .cornerRadius(12)
                            .overlay(
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(Color.africaGold.opacity(0.5), lineWidth: 1)
                            )
                        }
                        .padding(.horizontal)
                        
                        // Location
                        FormField(
                            icon: "location.fill",
                            label: "Location/City",
                            text: $registrationData.location,
                            placeholder: "e.g., Lagos, Nairobi, Johannesburg"
                        )
                        
                        // Years Experience
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Years of Experience: \(registrationData.yearsExperience)")
                                .fontWeight(.medium)
                                .foregroundColor(.africaBrown)
                            
                            HStack {
                                Text("1")
                                    .font(.caption)
                                    .foregroundColor(.africaGreen)
                                Slider(value: Binding(
                                    get: { Double(registrationData.yearsExperience) },
                                    set: { registrationData.yearsExperience = Int($0) }
                                ), in: 1...30, step: 1)
                                Text("30")
                                    .font(.caption)
                                    .foregroundColor(.africaGreen)
                            }
                            .padding(.horizontal)
                        }
                        .padding()
                        .background(Color.white)
                        .cornerRadius(12)
                        .overlay(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(Color.africaGold.opacity(0.5), lineWidth: 1)
                        )
                        .padding(.horizontal)
                        
                        // Description
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Business Description")
                                .fontWeight(.medium)
                                .foregroundColor(.africaBrown)
                            
                            TextEditor(text: $registrationData.businessDescription)
                                .frame(height: 120)
                                .padding(8)
                                .background(Color.white)
                                .cornerRadius(12)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 12)
                                        .stroke(Color.africaGold.opacity(0.5), lineWidth: 1)
                                )
                                .overlay(
                                    Group {
                                        if registrationData.businessDescription.isEmpty {
                                            Text("Describe your services, expertise, etc...")
                                                .foregroundColor(.gray.opacity(0.6))
                                                .padding(.horizontal, 12)
                                                .padding(.vertical, 8)
                                                .allowsHitTesting(false)
                                        }
                                    },
                                    alignment: .topLeading
                                )
                        }
                        .padding(.horizontal)
                        
                        // Optional Fields Note
                        Text("Note: You can update these details anytime from your profile.")
                            .font(.caption)
                            .foregroundColor(.africaGreen)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(.horizontal)
                            .padding(.top, 10)
                        
                        Spacer(minLength: 30)
                    }
                }
                
                // Complete Registration Button - USING YOUR COLORS
                Button(action: completeRegistration) {
                    HStack {
                        Image(systemName: "checkmark.circle.fill")
                        Text("Complete Registration")
                    }
                    .fontWeight(.bold)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(
                        LinearGradient(
                            colors: [.africaGreen, .africaOrange],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .foregroundColor(.white)
                    .cornerRadius(12)
                    .shadow(color: .africaGreen.opacity(0.3), radius: 5, x: 0, y: 3)
                }
                .padding(.horizontal)
                .padding(.bottom, 30)
            }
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
    
    private func completeRegistration() {
        print("Business registration completed!")
        print("Business: \(registrationData.businessName)")
        print("Category: \(registrationData.serviceCategory)")
        print("Location: \(registrationData.location)")
        print("Experience: \(registrationData.yearsExperience) years")
        print("Description: \(registrationData.businessDescription)")
        
        // TODO: Save to backend
        // Then navigate to main app or success screen
        
        // Dismiss both views to go back to main screen
        dismiss()
    }
}

// Data model to pass between views
struct RegistrationData {
    // Personal details
    var fullName = ""
    var email = ""
    var phone = ""
    var password = ""
    var confirmPassword = ""
    
    // Business details
    var businessName = ""
    var serviceCategory = ""
    var businessDescription = ""
    var location = ""
    var yearsExperience = 1
}

struct BusinessDetailsView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationStack {
            BusinessDetailsView(registrationData: .constant(RegistrationData()))
        }
    }
}
