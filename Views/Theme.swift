//
//  Theme.swift
//  AfricanServicesHU
//
//  Created by Masego Mabe on 2026. 02. 09..
//

import SwiftUI

// AFRICAN COLOR PALETTE
extension Color {
    static let africaGreen = Color(red: 0.0, green: 0.5, blue: 0.2)
    static let africaGold = Color(red: 0.9, green: 0.7, blue: 0.1)
    static let africaBrown = Color(red: 0.4, green: 0.2, blue: 0.1)
    static let africaRed = Color(red: 0.8, green: 0.1, blue: 0.1)
    static let africaOrange = Color(red: 1.0, green: 0.5, blue: 0.0)
}

// Africa Shape
struct AfricaShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        
        path.move(to: CGPoint(x: rect.width * 0.3, y: rect.height * 0.2))
        path.addLine(to: CGPoint(x: rect.width * 0.7, y: rect.height * 0.1))
        path.addLine(to: CGPoint(x: rect.width * 0.9, y: rect.height * 0.4))
        path.addLine(to: CGPoint(x: rect.width * 0.8, y: rect.height * 0.8))
        path.addLine(to: CGPoint(x: rect.width * 0.4, y: rect.height * 0.9))
        path.addLine(to: CGPoint(x: rect.width * 0.2, y: rect.height * 0.6))
        path.addLine(to: CGPoint(x: rect.width * 0.1, y: rect.height * 0.3))
        path.closeSubpath()
        
        return path
    }
}
