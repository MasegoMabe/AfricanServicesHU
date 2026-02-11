//
//  ServiceProviderProfile.swift
//  AfricanServicesHU
//
//  Created by Masego Mabe on 2026. 02. 09..
//

import SwiftUI

struct ServiceProviderDetailsView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var businessName = ""
    @State private var serviceCategory = ""
    @State private var businessDescription = ""
    @State private var location = ""
    @State private var yearsExperience = 1
    @State private var selectedCategories: Set<String> = []
    
    let categories = [
        "Construction", "Cleaning", "Electrical", "Plumbing",
        "Catering", "Transport", "Tutoring", "Beauty",
        "Repairs", "Gardening", "IT Services", "Healthcare"
    ]
    
    var body: some View {
        ScrollView {
            VStack(spacing: 25) {
                // Header
                VStack(spacing: 12) {
                    Image(systemName: "building.2.fill")
                        .font(.system(size: 50))
                        .foregroundColor(.africaGreen)
                    
                    Text("Business Details")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(.africaBrown)
                    
                    Text("Tell us about your business to start offering services")
                        .foregroundColor(.africaGreen)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                }
                .padding(.top, 20)
                
                // Form
                VStack(spacing: 20) {
                    // Business Name
                    BusinessFormField(
                        icon: "building.fill",
                        label: "Business Name",
                        text: $businessName,
                        placeholder: "e.g., Johnson's Plumbing Services"
                    )
                    
                    // Service Category
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Service Category")
                            .fontWeight(.medium)
                            .foregroundColor(.africaBrown)
                        
                        Picker("Select Category", selection: $serviceCategory) {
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
                    
                    // Location
                    BusinessFormField(
                        icon: "location.fill",
                        label: "Location/City",
                        text: $location,
                        placeholder: "e.g., Lagos, Nairobi, Johannesburg"
                    )
                    
                    // Years of Experience
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Years of Experience: \(yearsExperience)")
                            .fontWeight(.medium)
                            .foregroundColor(.africaBrown)
                        
                        HStack {
                            Text("1")
                            Slider(value: Binding(
                                get: { Double(yearsExperience) },
                                set: { yearsExperience = Int($0) }
                            ), in: 1...30, step: 1)
                            Text("30")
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
                    
                    // Business Description
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Business Description")
                            .fontWeight(.medium)
                            .foregroundColor(.africaBrown)
                        
                        TextEditor(text: $businessDescription)
                            .frame(height: 120)
                            .padding(8)
                            .background(Color.white)
                            .cornerRadius(12)
                            .overlay(
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(Color.africaGold.opacity(0.5), lineWidth: 1)
                            )
                    }
                    
                    // Additional Services (Chip Selection) - SIMPLIFIED VERSION
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Additional Services (Optional)")
                            .fontWeight(.medium)
                            .foregroundColor(.africaBrown)
                        
                        // Simplified chip view without FlexibleView complexity
                        LazyVGrid(columns: [
                            GridItem(.flexible()),
                            GridItem(.flexible())
                        ], spacing: 10) {
                            ForEach(categories, id: \.self) { category in
                                ChipView(
                                    title: category,
                                    isSelected: selectedCategories.contains(category)
                                ) {
                                    if selectedCategories.contains(category) {
                                        selectedCategories.remove(category)
                                    } else {
                                        selectedCategories.insert(category)
                                    }
                                }
                            }
                        }
                    }
                    .padding(.vertical)
                }
                .padding(.horizontal)
                
                // Complete Button
                Button(action: completeProfile) {
                    HStack {
                        Image(systemName: "checkmark.circle.fill")
                        Text("Complete Profile")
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
                .padding(.top, 10)
                
                // Skip for now (for service users)
                Button("Skip for now") {
                    dismiss()
                }
                .font(.callout)
                .foregroundColor(.africaGold)
                .padding(.top, 10)
                
                Spacer()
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
    
    private func completeProfile() {
        print("Business Profile: \(businessName), \(serviceCategory), \(location)")
        dismiss()
    }
}

// SIMPLIFIED: Business Form Field (different from RegisterView's FormField)
struct BusinessFormField: View {
    let icon: String
    let label: String
    @Binding var text: String
    let placeholder: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(label)
                .fontWeight(.medium)
                .foregroundColor(.africaBrown)
            
            HStack {
                Image(systemName: icon)
                    .foregroundColor(.africaGreen)
                TextField(placeholder, text: $text)
                    .textFieldStyle(PlainTextFieldStyle())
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

// SIMPLIFIED: Chip View
struct ChipView: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.caption)
                .fontWeight(.medium)
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .background(isSelected ? Color.africaGreen : Color.gray.opacity(0.1))
                .foregroundColor(isSelected ? .white : .africaBrown)
                .cornerRadius(20)
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(isSelected ? Color.africaGreen : Color.gray.opacity(0.3), lineWidth: 1)
                )
        }
    }
}

struct ServiceProviderDetailsView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationStack {
            ServiceProviderDetailsView()
        }
    }
}
