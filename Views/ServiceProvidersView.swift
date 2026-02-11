//
//  ServiceProvidersView.swift
//  AfricanServicesHU
//
//  Created by Masego Mabe on 2026. 02. 11..
//

import SwiftUI

struct ServiceProvidersView: View {
    
    let service: String
    
    private let mockProviders: [String: [String]] = [
        "Nail Technician": ["Ama Ndlovu", "Zanele Khumalo"],
        "Hair Stylist": ["Thabo Mensah", "Aisha Okoro"],
        "Makeup Artist": ["Fatima Diallo", "Nomsa Dube"],
        "Childcare Provider": ["Chiamaka Obi", "Lerato Mokoena"],
        "Cleaner": ["Kwame Asante", "Bongiwe Sithole"],
        "Photographer": ["Tendai Moyo", "Yusuf Abdi"],
        "Caterer": ["Amina Hassan", "Sipho Nkosi"]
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
                    
                    Text(service)
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(.africaBrown)
                        .padding(.top, 20)
                    
                    ForEach(mockProviders[service] ?? [], id: \.self) { provider in
                        
                        VStack(alignment: .leading, spacing: 12) {
                            
                            Text(provider)
                                .font(.headline)
                                .foregroundColor(.africaBrown)
                            
                            Button(action: {
                                print("Booked \(provider)")
                            }) {
                                Text("Book")
                                    .fontWeight(.semibold)
                                    .frame(maxWidth: .infinity)
                                    .padding()
                                    .background(Color.africaGreen)
                                    .foregroundColor(.white)
                                    .cornerRadius(10)
                            }
                        }
                        .padding()
                        .background(Color.white)
                        .cornerRadius(14)
                        .shadow(color: .black.opacity(0.05), radius: 5, x: 0, y: 3)
                        .padding(.horizontal)
                    }
                    
                    Spacer(minLength: 40)
                }
            }
        }
    }
}

