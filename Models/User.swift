//
//  User.swift
//  AfricanServicesHU
//
//  Created by Masego Mabe on 2026. 02. 09..
//

import Foundation

struct User: Identifiable, Codable {
    let id: String
    let email: String
    let fullName: String
    let phoneNumber: String
    var role: UserRole
    var profileImageURL: String?
    let createdAt: Date
}
