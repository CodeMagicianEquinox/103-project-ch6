//
//  Professor.swift
//  103-project-ch6
//
//  Created by Codex on 3/10/26.
//

import Foundation

final class Professor: Identifiable {
    let id = UUID()
    let firstName: String
    let lastName: String
    let phoneNumber: String

    init(firstName: String, lastName: String, phoneNumber: String) {
        self.firstName = firstName
        self.lastName = lastName
        self.phoneNumber = phoneNumber
    }
}
