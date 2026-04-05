//
//  TripListView.swift
//  TravelPlanner
//
//  Created by Fahad knan, Tasbir Ahammed
//

import SwiftUI

struct TripListView: View {
    @EnvironmentObject var authManager: AuthManager
    @EnvironmentObject var tripManager: TripManager
    @State private var showingAddTrip = false
    
    var body: some View {
        NavigationView {
            ZStack {
                if tripManager.trips.isEmpty {
                    VStack(spacing: 20) {
                        Image(systemName: "suitcase")
                            .font(.system(size: 60))
                            .foregroundColor(.gray)
                        
                        Text("No Trips Yet")
                            .font(.title2)
                            .fontWeight(.semibold)
                        
                        Text("Start planning your next adventure!")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                        
                        Button(action: {
                            showingAddTrip = true
                        }) {
                            Label("Add Your First Trip", systemImage: "plus.circle.fill")
                                .font(.headline)
                                .foregroundColor(.white)
                                .padding()
                                .background(Color.blue)
                                .cornerRadius(10)
                        }
                    }
                } else {
                    List {
                        ForEach(tripManager.trips) { trip in
                            NavigationLink(destination: TripDetailView(trip: trip)) {
                                TripRowView(trip: trip)
                            }
                        }
                        .onDelete(perform: deleteTrips)
                    }
                }
            }
            .navigationTitle("My Trips")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {
                        showingAddTrip = true
                    }) {
                        Image(systemName: "plus")
                    }
                }
                
                ToolbarItem(placement: .navigationBarLeading) {
                    Button(action: {
                        authManager.signOut()
                    }) {
                        Text("Sign Out")
                            .font(.subheadline)
                    }
                }
            }
            .sheet(isPresented: $showingAddTrip) {
                AddTripView()
            }
            .onAppear {
                tripManager.loadTrips()
            }
        }
    }
    
    private func deleteTrips(at offsets: IndexSet) {
        for index in offsets {
            tripManager.deleteTrip(tripManager.trips[index])
        }
    }
}

struct TripRowView: View {
    let trip: Trip
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(trip.title)
                    .font(.headline)
                
                Spacer()
                
                if trip.budget > 0 {
                    Text("$\(Int(trip.budget))")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
            }
            
            HStack {
                Image(systemName: "mappin.circle.fill")
                    .foregroundColor(.red)
                Text(trip.destination)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            
            HStack {
                Image(systemName: "calendar")
                    .foregroundColor(.blue)
                Text(formatDateRange(trip.startDate, trip.endDate))
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            
            if !trip.activities.isEmpty {
                HStack {
                    Image(systemName: "list.bullet")
                        .foregroundColor(.green)
                    Text("\(trip.activities.count) activities")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
        }
        .padding(.vertical, 4)
    }
    
    private func formatDateRange(_ start: Date, _ end: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .none
        
        return "\(formatter.string(from: start)) - \(formatter.string(from: end))"
    }
}

#Preview {
    TripListView()
        .environmentObject(AuthManager())
        .environmentObject(TripManager())
}

