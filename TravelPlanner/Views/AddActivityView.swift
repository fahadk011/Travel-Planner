//
//  AddActivityView.swift
//  TravelPlanner
//
//  Created by Fahad knan, Tasbir Ahammed
//

import SwiftUI

struct AddActivityView: View {
    @Environment(\.dismiss) var dismiss
    @Binding var trip: Trip
    
    @State private var name = ""
    @State private var date = Date()
    @State private var time = ""
    @State private var location = ""
    @State private var notes = ""
    @State private var cost = ""
    
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Activity Information")) {
                    TextField("Activity Name", text: $name)
                    TextField("Location", text: $location)
                    
                    DatePicker("Date", selection: $date, displayedComponents: .date)
                    TextField("Time (e.g., 10:00 AM)", text: $time)
                }
                
                Section(header: Text("Details")) {
                    TextField("Cost ($)", text: $cost)
                        .keyboardType(.decimalPad)
                    
                    TextField("Notes", text: $notes, axis: .vertical)
                        .lineLimit(3...6)
                }
            }
            .navigationTitle("New Activity")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") {
                        saveActivity()
                    }
                    .disabled(name.isEmpty)
                }
            }
        }
    }
    
    private func saveActivity() {
        let costValue = Double(cost) ?? 0.0
        
        let newActivity = Activity(
            name: name,
            date: date,
            time: time,
            location: location,
            notes: notes,
            cost: costValue
        )
        
        var updatedTrip = trip
        updatedTrip.activities.append(newActivity)
        trip = updatedTrip
        
        dismiss()
    }
}

#Preview {
    AddActivityView(trip: .constant(Trip(
        title: "Test Trip",
        destination: "Paris",
        startDate: Date(),
        endDate: Date()
    )))
}

