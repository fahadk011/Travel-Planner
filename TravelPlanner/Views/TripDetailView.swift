//
//  TripDetailView.swift
//  TravelPlanner
//
//  Created by Fahad knan, Tasbir Ahammed
//

import SwiftUI

struct TripDetailView: View {
    @EnvironmentObject var tripManager: TripManager
    @EnvironmentObject var travelAPI: TravelAPI
    @State var trip: Trip
    @State private var showingEditTrip = false
    @State private var showingAddActivity = false
    @State private var destinationInfo: DestinationInfo?
    @State private var isLoadingInfo = false
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                // Trip Header
                VStack(alignment: .leading, spacing: 10) {
                    Text(trip.title)
                        .font(.largeTitle)
                        .fontWeight(.bold)
                    
                    HStack {
                        Image(systemName: "mappin.circle.fill")
                            .foregroundColor(.red)
                        Text(trip.destination)
                            .font(.title2)
                    }
                    
                    HStack {
                        Image(systemName: "calendar")
                            .foregroundColor(.blue)
                        Text(formatDateRange(trip.startDate, trip.endDate))
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    
                    if trip.budget > 0 {
                        HStack {
                            Image(systemName: "dollarsign.circle.fill")
                                .foregroundColor(.green)
                            Text("Budget: $\(Int(trip.budget))")
                                .font(.subheadline)
                        }
                    }
                }
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color(.systemGray6))
                .cornerRadius(12)
                
                // Destination Info
                if let info = destinationInfo {
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Destination Information")
                            .font(.headline)
                        
                        if !info.description.isEmpty {
                            Text(info.description)
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                        
                        if let weather = info.weather {
                            HStack {
                                Image(systemName: "cloud.sun")
                                Text("Weather: \(weather)")
                            }
                            .font(.caption)
                        }
                        
                        if let currency = info.currency {
                            HStack {
                                Image(systemName: "creditcard")
                                Text("Currency: \(currency)")
                            }
                            .font(.caption)
                        }
                    }
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(12)
                } else if isLoadingInfo {
                    HStack {
                        ProgressView()
                        Text("Loading destination info...")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                }
                
                // Description
                if !trip.description.isEmpty {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Description")
                            .font(.headline)
                        Text(trip.description)
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(12)
                }
                
                // Activities Section
                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        Text("Activities")
                            .font(.headline)
                        
                        Spacer()
                        
                        Button(action: {
                            showingAddActivity = true
                        }) {
                            Image(systemName: "plus.circle.fill")
                                .foregroundColor(.blue)
                        }
                    }
                    
                    if trip.activities.isEmpty {
                        Text("No activities planned yet. Add your first activity!")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(Color(.systemGray6))
                            .cornerRadius(8)
                    } else {
                        ForEach(trip.activities.sorted(by: { $0.date < $1.date })) { activity in
                            ActivityRowView(activity: activity)
                        }
                    }
                }
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(12)
                
                // Notes
                if !trip.notes.isEmpty {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Notes")
                            .font(.headline)
                        Text(trip.notes)
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(12)
                }
            }
            .padding()
        }
        .navigationTitle("Trip Details")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button("Edit") {
                    showingEditTrip = true
                }
            }
        }
        .sheet(isPresented: $showingEditTrip) {
            AddTripView(trip: trip)
        }
        .sheet(isPresented: $showingAddActivity) {
            AddActivityView(trip: $trip)
        }
        .onAppear {
            loadDestinationInfo()
        }
        .onChange(of: trip) { newTrip in
            tripManager.updateTrip(newTrip)
        }
    }
    
    private func formatDateRange(_ start: Date, _ end: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateStyle = .long
        formatter.timeStyle = .none
        
        return "\(formatter.string(from: start)) - \(formatter.string(from: end))"
    }
    
    private func loadDestinationInfo() {
        isLoadingInfo = true
        travelAPI.fetchDestinationInfo(destination: trip.destination) { info in
            destinationInfo = info
            isLoadingInfo = false
        }
    }
}

struct ActivityRowView: View {
    let activity: Activity
    
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text(activity.name)
                    .font(.headline)
                
                if !activity.location.isEmpty {
                    HStack {
                        Image(systemName: "mappin")
                            .font(.caption)
                        Text(activity.location)
                            .font(.caption)
                    }
                    .foregroundColor(.secondary)
                }
                
                HStack {
                    if !activity.time.isEmpty {
                        Image(systemName: "clock")
                            .font(.caption)
                        Text(activity.time)
                            .font(.caption)
                    }
                    
                    if activity.cost > 0 {
                        Text("• $\(Int(activity.cost))")
                            .font(.caption)
                    }
                }
                .foregroundColor(.secondary)
            }
            
            Spacer()
            
            Text(formatActivityDate(activity.date))
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .padding()
        .background(Color.white)
        .cornerRadius(8)
    }
    
    private func formatActivityDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateStyle = .short
        formatter.timeStyle = .none
        return formatter.string(from: date)
    }
}

#Preview {
    NavigationView {
        TripDetailView(trip: Trip(
            title: "Paris Adventure",
            destination: "Paris, France",
            startDate: Date(),
            endDate: Date().addingTimeInterval(86400 * 7),
            description: "A wonderful trip to the City of Light",
            activities: [
                Activity(name: "Visit Eiffel Tower", date: Date(), time: "10:00 AM", location: "Champ de Mars", cost: 25.0)
            ],
            budget: 2000.0
        ))
    }
    .environmentObject(TripManager())
    .environmentObject(TravelAPI())
}

