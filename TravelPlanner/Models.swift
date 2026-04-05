//
//  Models.swift
//  TravelPlanner
//
//  Created by Fahad knan, Tasbir Ahammed
//

import Foundation

// MARK: - Trip Model
struct Trip: Identifiable, Codable {
    let id: UUID
    var title: String
    var destination: String
    var startDate: Date
    var endDate: Date
    var description: String
    var activities: [Activity]
    var budget: Double
    var notes: String
    
    init(id: UUID = UUID(), title: String, destination: String, startDate: Date, endDate: Date, description: String = "", activities: [Activity] = [], budget: Double = 0.0, notes: String = "") {
        self.id = id
        self.title = title
        self.destination = destination
        self.startDate = startDate
        self.endDate = endDate
        self.description = description
        self.activities = activities
        self.budget = budget
        self.notes = notes
    }
}

// MARK: - Activity Model
struct Activity: Identifiable, Codable {
    let id: UUID
    var name: String
    var date: Date
    var time: String
    var location: String
    var notes: String
    var cost: Double
    
    init(id: UUID = UUID(), name: String, date: Date, time: String = "", location: String = "", notes: String = "", cost: Double = 0.0) {
        self.id = id
        self.name = name
        self.date = date
        self.time = time
        self.location = location
        self.notes = notes
        self.cost = cost
    }
}

// MARK: - Travel Destination Info (from API)
struct DestinationInfo: Codable {
    var name: String
    var country: String
    var description: String
    var weather: String?
    var currency: String?
    var timezone: String?
}

// MARK: - API Response Models
struct TravelAPIResponse: Codable {
    var destinations: [DestinationInfo]?
    var error: String?
}

