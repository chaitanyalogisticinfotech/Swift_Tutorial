//
//  User.swift
//  UserListApp
//
//  Created by vijay on 06/02/26.
//

import Foundation

struct User: Codable {
    let id: Int
    let firstName: String
    let lastName: String

    var name: String {
            "\(firstName) \(lastName)"
    }
}

