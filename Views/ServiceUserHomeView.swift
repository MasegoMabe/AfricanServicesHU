//
//  ServiceUserHomeView.swift
//  AfricanServicesHU
//
//  Created by Masego Mabe on 2026. 02. 11..
//

import SwiftUI

struct ServiceUserHomeView: View {
    
    private let services = [
        "Nail Technician",
        "Hair Stylist",
        "Makeup Artist",
        "Childcare Provider",
        "Cleaner",
        "Photographer",
        "Caterer"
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
                       
                       Text("Browse Services")
                           .font(.title2)
                           .fontWeight(.bold)
                           .foregroundColor(.africaBrown)
                           .padding(.top, 20)
                       
                       ForEach(services, id: \.self) { service in
                           
                           NavigationLink(destination: ServiceProvidersView(service: service)) {
                               
                               HStack {
                                   Text(service)
                                       .font(.headline)
                                       .foregroundColor(.africaBrown)
                                   
                                   Spacer()
                                   
                                   Image(systemName: "chevron.right")
                                       .foregroundColor(.africaGreen)
                               }
                               .padding()
                               .background(Color.white)
                               .cornerRadius(14)
                               .shadow(color: .black.opacity(0.05), radius: 5, x: 0, y: 3)
                           }
                           .padding(.horizontal)
                       }
                       
                       Spacer(minLength: 40)
                   }
               }
           }
           .navigationBarBackButtonHidden(true)
       }
   }
