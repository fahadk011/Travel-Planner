//
//  TripManager.swift
//  TravelPlanner
//
//  Created by Fahad knan, Tasbir Ahammed
//

import Foundation
import SwiftUI

// MARK: - Trip Manager with File System Storage
class TripManager: ObservableObject {
    @Published var trips: [Trip] = []
    
    private let fileManager = FileManager.default
    private var tripsURL: URL {
        let documentsPath = fileManager.urls(for: .documentDirectory, in: .userDomainMask)[0]
        return documentsPath.appendingPathComponent("trips.json")
    }
    
    init() {
        loadTrips()
    }
    
    // MARK: - File Operations
    
    func loadTrips() {
        guard fileManager.fileExists(atPath: tripsURL.path) else {
            trips = []
            return
        }
        
        do {
            let data = try Data(contentsOf: tripsURL)
            trips = try JSONDecoder().decode([Trip].self, from: data)
        } catch {
            print("Error loading trips: \(error)")
            trips = []
        }
    }
    
    func saveTrips() {
        do {
            let encoder = JSONEncoder()
            encoder.dateEncodingStrategy = .iso8601
            let data = try encoder.encode(trips)
            try data.write(to: tripsURL, options: .atomic)
        } catch {
            print("Error saving trips: \(error)")
        }
    }
    
    // MARK: - Trip Operations
    
    func addTrip(_ trip: Trip) {
        trips.append(trip)
        saveTrips()
    }
    
    func updateTrip(_ trip: Trip) {
        if let index = trips.firstIndex(where: { $0.id == trip.id }) {
            trips[index] = trip
            saveTrips()
        }
    }
    
    func deleteTrip(_ trip: Trip) {
        trips.removeAll { $0.id == trip.id }
        saveTrips()
    }
    
    func getTrip(by id: UUID) -> Trip? {
        return trips.first { $0.id == id }
    }
}

