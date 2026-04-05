//
//  TravelPlannerApp.swift
//  TravelPlanner
//
//  Created by Fahad knan, Tasbir Ahammed
//

import SwiftUI

@main
struct TravelPlannerApp: App {
    @StateObject private var authManager = AuthManager()
    @StateObject private var tripManager = TripManager()
    @StateObject private var travelAPI = TravelAPI()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(authManager)
                .environmentObject(tripManager)
                .environmentObject(travelAPI)
        }
    }
}

