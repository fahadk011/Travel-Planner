//
//  ContentView.swift
//  TravelPlanner
//
//  Created by Fahad knan, Tasbir Ahammed
//

import SwiftUI

struct ContentView: View {
    @EnvironmentObject var authManager: AuthManager
    
    var body: some View {
        Group {
            if authManager.isAuthenticated {
                TripListView()
            } else {
                AuthView()
            }
        }
        .onAppear {
            authManager.checkAuthentication()
        }
    }
}

#Preview {
    ContentView()
        .environmentObject(AuthManager())
        .environmentObject(TripManager())
        .environmentObject(TravelAPI())
}

