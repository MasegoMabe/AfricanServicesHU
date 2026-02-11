import SwiftUI

struct ProviderRegistrationView: View {
    @Environment(\.dismiss) private var dismiss
    
    @State private var companyName = ""
    @State private var selectedService = ""
    @State private var bio = ""
    @State private var location = ""
    
    @State private var companyError = false
    @State private var serviceError = false
    @State private var locationError = false
    
    private let services = [
        "Nail Technician",
        "Hair Stylist",
        "Makeup Artist",
        "Photographer",
        "Caterer",
        "Childcare Provider",
        "Cleaner"
    ]
    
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
                    
                    Text("Provider Registration")
                        .font(.title)
                        .fontWeight(.bold)
                        .foregroundColor(.africaBrown)
                        .padding(.top, 20)
                    
                    VStack(spacing: 16) {
                        
                        // Company Name
                        ValidatedField(
                            icon: "building.2.fill",
                            placeholder: "Business / Company Name",
                            text: $companyName,
                            isError: companyError,
                            errorMessage: "Business name is required"
                        )
                        
                        // Service Dropdown (FIXED SIZE)
                        VStack(alignment: .leading, spacing: 4) {
                            
                            HStack {
                                Image(systemName: "briefcase.fill")
                                    .foregroundColor(.africaGreen)
                                    .frame(width: 20)
                                
                                Picker("Select Service", selection: $selectedService) {
                                    Text("Select Service").tag("")
                                    ForEach(services, id: \.self) { service in
                                        Text(service).tag(service)
                                    }
                                }
                                .pickerStyle(.menu)
                                .frame(maxWidth: .infinity, alignment: .leading)
                            }
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(Color.white)
                            .cornerRadius(12)
                            .overlay(
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(serviceError ? Color.red : Color.africaGold.opacity(0.5), lineWidth: 1)
                            )
                            
                            if serviceError {
                                Text("Please select a service")
                                    .font(.caption2)
                                    .foregroundColor(.red)
                            }
                        }
                        
                        // Location
                        ValidatedField(
                            icon: "location.fill",
                            placeholder: "City / Location",
                            text: $location,
                            isError: locationError,
                            errorMessage: "Location is required"
                        )
                        
                        // Bio
                        VStack(alignment: .leading, spacing: 6) {
                            Text("About Your Business")
                                .font(.subheadline)
                                .foregroundColor(.africaBrown)
                            
                            TextEditor(text: $bio)
                                .frame(height: 100)
                                .padding(8)
                                .background(Color.white)
                                .cornerRadius(12)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 12)
                                        .stroke(Color.africaGold.opacity(0.5), lineWidth: 1)
                                )
                        }
                    }
                    .padding(.horizontal)
                    
                    Button(action: registerProvider) {
                        HStack {
                            Image(systemName: "checkmark.circle.fill")
                            Text("Register")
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
                    }
                    .padding(.horizontal)
                    .padding(.top, 10)
                    
                    Spacer(minLength: 40)
                }
                .padding(.bottom, 40)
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
    
    private func registerProvider() {
        companyError = companyName.trimmingCharacters(in: .whitespaces).isEmpty
        serviceError = selectedService.isEmpty
        locationError = location.trimmingCharacters(in: .whitespaces).isEmpty
        
        if !(companyError || serviceError || locationError) {
            print("Provider Registered:")
            print("Company: \(companyName)")
            print("Service: \(selectedService)")
            print("Location: \(location)")
            dismiss()
        }
    }
}
