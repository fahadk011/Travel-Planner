//
//  AuthManager.swift
//  TravelPlanner
//
//  Created by Fahad knan, Tasbir Ahammed
//

import Foundation
import SwiftUI

// MARK: - Authentication Manager
// Note: This is a simplified authentication system
// For production, integrate with Firebase Authentication or another secure auth service

class AuthManager: ObservableObject {
    @Published var isAuthenticated = false
    @Published var currentUser: User?
    
    private let userDefaults = UserDefaults.standard
    private let authKey = "isAuthenticated"
    private let userKey = "currentUser"
    
    struct User: Codable {
        let id: String
        let email: String
        let name: String
    }
    
    init() {
        checkAuthentication()
    }
    
    func checkAuthentication() {
        // Check if user is already authenticated
        if userDefaults.bool(forKey: authKey) {
            if let userData = userDefaults.data(forKey: userKey),
               let user = try? JSONDecoder().decode(User.self, from: userData) {
                self.currentUser = user
                self.isAuthenticated = true
            }
        }
    }
    
    func signIn(email: String, password: String, completion: @escaping (Error?) -> Void) {
        // Simulate authentication
        // In production, this would call Firebase Auth or your backend
        
        // For demo purposes, accept any email/password
        // In production, validate credentials properly
        guard !email.isEmpty, !password.isEmpty else {
            completion(NSError(domain: "AuthError", code: 400, userInfo: [NSLocalizedDescriptionKey: "Email and password are required"]))
            return
        }
        
        // Simulate network delay
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            let user = User(id: UUID().uuidString, email: email, name: email.components(separatedBy: "@").first ?? "User")
            
            self.currentUser = user
            self.isAuthenticated = true
            
            // Save to UserDefaults
            self.userDefaults.set(true, forKey: self.authKey)
            if let userData = try? JSONEncoder().encode(user) {
                self.userDefaults.set(userData, forKey: self.userKey)
            }
            
            completion(nil)
        }
    }
    
    func signUp(email: String, password: String, name: String, completion: @escaping (Error?) -> Void) {
        // Simulate registration
        // In production, this would call Firebase Auth or your backend
        
        guard !email.isEmpty, !password.isEmpty, !name.isEmpty else {
            completion(NSError(domain: "AuthError", code: 400, userInfo: [NSLocalizedDescriptionKey: "All fields are required"]))
            return
        }
        
        guard password.count >= 6 else {
            completion(NSError(domain: "AuthError", code: 400, userInfo: [NSLocalizedDescriptionKey: "Password must be at least 6 characters"]))
            return
        }
        
        // Simulate network delay
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            let user = User(id: UUID().uuidString, email: email, name: name)
            
            self.currentUser = user
            self.isAuthenticated = true
            
            // Save to UserDefaults
            self.userDefaults.set(true, forKey: self.authKey)
            if let userData = try? JSONEncoder().encode(user) {
                self.userDefaults.set(userData, forKey: self.userKey)
            }
            
            completion(nil)
        }
    }
    
    func signOut() {
        currentUser = nil
        isAuthenticated = false
        
        userDefaults.removeObject(forKey: authKey)
        userDefaults.removeObject(forKey: userKey)
    }
}

