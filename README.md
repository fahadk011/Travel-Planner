# Travel Planner App

A comprehensive iOS travel planning application built with Swift and SwiftUI.

## Features

- **Authentication System**: Sign up and sign in functionality
- **Trip Management**: Create, view, edit, and delete trips
- **Activity Planning**: Add activities to your trips with details like time, location, and cost
- **File Management**: Local storage of trips using FileManager
- **API Integration**: Support for fetching destination information (JSON/XML ready)
- **Dynamic Screens**: Modern SwiftUI interface with navigation

## Project Structure

```
TravelPlanner/
├── TravelPlannerApp.swift      # App entry point
├── ContentView.swift            # Main content view with authentication check
├── Models.swift                 # Data models (Trip, Activity, DestinationInfo)
├── AuthManager.swift            # Authentication management
├── TripManager.swift            # Trip CRUD operations with file storage
├── TravelAPI.swift              # API integration for travel data
└── Views/
    ├── AuthView.swift           # Login/Sign up screen
    ├── TripListView.swift       # List of all trips
    ├── TripDetailView.swift     # Detailed trip view
    ├── AddTripView.swift        # Add/Edit trip form
    └── AddActivityView.swift    # Add activity form
```

## Requirements

- iOS 17.0+
- Xcode 15.0+
- Swift 5.0+

## Setup Instructions

1. Open `TravelPlanner.xcodeproj` in Xcode
2. Build and run the project on a simulator or device
3. The app will start with the authentication screen

## Features in Detail

### Authentication
- Simple email/password authentication
- Sign up and sign in flows
- Session persistence using UserDefaults
- Ready for Firebase integration (commented examples provided)

### Trip Management
- Create trips with title, destination, dates, budget, and notes
- View all trips in a list
- Edit existing trips
- Delete trips with swipe gesture
- Activities are stored within each trip

### File Management
- Trips are saved locally using FileManager
- Data persists between app launches
- JSON encoding/decoding for trip data

### API Integration
- `TravelAPI` class ready for backend integration
- Supports both JSON and XML formats
- Mock data provided for demo purposes
- Easy to connect to real APIs (Firebase, Azure, AWS, etc.)

## Backend Integration

The app is structured to easily integrate with:
- **Firebase**: Replace AuthManager with Firebase Auth, use Firestore for trips
- **Azure**: Use Azure Mobile Apps SDK
- **AWS Amplify**: Integrate Amplify Auth and DataStore
- **Custom Backend**: Use TravelAPI class to connect to your REST API

## Future Enhancements

- Firebase Authentication integration
- Cloud storage for trips (Firestore/CloudKit)
- Real-time destination information from travel APIs
- Photo attachments for trips
- Map integration for destinations
- Weather forecasts
- Currency conversion
- Sharing trips with other users

## Team

Created by Fahad knan and Tasbir Ahammed

## License

This project is for educational purposes.

