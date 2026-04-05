//
//  AddTripView.swift
//  TravelPlanner
//
//  Created by Fahad knan, Tasbir Ahammed
//

import SwiftUI

struct AddTripView: View {
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var tripManager: TripManager
    
    let trip: Trip?
    
    @State private var title: String
    @State private var destination: String
    @State private var startDate: Date
    @State private var endDate: Date
    @State private var description: String
    @State private var budget: String
    @State private var notes: String
    
    init(trip: Trip? = nil) {
        self.trip = trip
        _title = State(initialValue: trip?.title ?? "")
        _destination = State(initialValue: trip?.destination ?? "")
        _startDate = State(initialValue: trip?.startDate ?? Date())
        _endDate = State(initialValue: trip?.endDate ?? Date().addingTimeInterval(86400 * 7))
        _description = State(initialValue: trip?.description ?? "")
        _budget = State(initialValue: trip != nil ? String(Int(trip!.budget)) : "")
        _notes = State(initialValue: trip?.notes ?? "")
    }
    
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Trip Information")) {
                    TextField("Trip Title", text: $title)
                    TextField("Destination", text: $destination)
                    
                    DatePicker("Start Date", selection: $startDate, displayedComponents: .date)
                    DatePicker("End Date", selection: $endDate, displayedComponents: .date)
                }
                
                Section(header: Text("Details")) {
                    TextField("Description", text: $description, axis: .vertical)
                        .lineLimit(3...6)
                    
                    TextField("Budget ($)", text: $budget)
                        .keyboardType(.decimalPad)
                    
                    TextField("Notes", text: $notes, axis: .vertical)
                        .lineLimit(3...6)
                }
            }
            .navigationTitle(trip == nil ? "New Trip" : "Edit Trip")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") {
                        saveTrip()
                    }
                    .disabled(title.isEmpty || destination.isEmpty)
                }
            }
        }
    }
    
    private func saveTrip() {
        let budgetValue = Double(budget) ?? 0.0
        
        if let existingTrip = trip {
            var updatedTrip = existingTrip
            updatedTrip.title = title
            updatedTrip.destination = destination
            updatedTrip.startDate = startDate
            updatedTrip.endDate = endDate
            updatedTrip.description = description
            updatedTrip.budget = budgetValue
            updatedTrip.notes = notes
            tripManager.updateTrip(updatedTrip)
        } else {
            let newTrip = Trip(
                title: title,
                destination: destination,
                startDate: startDate,
                endDate: endDate,
                description: description,
                activities: [],
                budget: budgetValue,
                notes: notes
            )
            tripManager.addTrip(newTrip)
        }
        
        dismiss()
    }
}

#Preview {
    AddTripView()
        .environmentObject(TripManager())
}

