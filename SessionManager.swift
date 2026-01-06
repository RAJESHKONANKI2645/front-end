//
//  SessionManager.swift
//  Agri Connect
//
//  Created by Mac-24 on 24/12/25.
//

import Foundation
import SwiftUI

final class SessionManager: ObservableObject {

    // MARK: - Published login state
    @Published var userEmail: String? = nil
    @Published var isLoggedIn: Bool = false

    init() {
        // DO NOT auto-login - always start fresh
        // User MUST verify credentials through database every time
        self.userEmail = nil
        self.isLoggedIn = false
        
        // Clear any stored session
        UserDefaults.standard.removeObject(forKey: "userEmail")
        UserDefaults.standard.removeObject(forKey: "userFullName")
    }

    // MARK: - Login (called only after database verification)
    func login(email: String) {
        self.userEmail = email
        self.isLoggedIn = true
        UserDefaults.standard.set(email, forKey: "userEmail")
    }

    // MARK: - Logout
    func logout() {
        self.userEmail = nil
        self.isLoggedIn = false
        UserDefaults.standard.removeObject(forKey: "userEmail")
        UserDefaults.standard.removeObject(forKey: "userFullName")
    }
}
