//
//  TravelAPI.swift
//  TravelPlanner
//
//  Created by Fahad knan, Tasbir Ahammed
//

import Foundation
import SwiftUI

// MARK: - Travel API Manager
// This class handles API calls for travel-related data
// Supports both JSON and XML formats (JSON is default)

class TravelAPI: ObservableObject {
    private let baseURL = "https://api.example.com/travel" // Replace with actual API endpoint
    
    // MARK: - Fetch Destination Information
    
    func fetchDestinationInfo(destination: String, completion: @escaping (DestinationInfo?) -> Void) {
        // For demo purposes, return mock data
        // In production, make actual API calls here
        
        // Simulate API delay
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            // Mock destination data
            let mockInfo = self.getMockDestinationInfo(for: destination)
            completion(mockInfo)
        }
        
        // Example of actual API call (commented out):
        /*
        guard let url = URL(string: "\(baseURL)/destination?name=\(destination.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? "")") else {
            completion(nil)
            return
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        
        URLSession.shared.dataTask(with: request) { data, response, error in
            guard let data = data, error == nil else {
                DispatchQueue.main.async {
                    completion(nil)
                }
                return
            }
            
            do {
                let decoder = JSONDecoder()
                let destinationInfo = try decoder.decode(DestinationInfo.self, from: data)
                DispatchQueue.main.async {
                    completion(destinationInfo)
                }
            } catch {
                print("Error decoding destination info: \(error)")
                DispatchQueue.main.async {
                    completion(nil)
                }
            }
        }.resume()
        */
    }
    
    // MARK: - Mock Data (for demo purposes)
    
    private func getMockDestinationInfo(for destination: String) -> DestinationInfo? {
        let destinationLower = destination.lowercased()
        
        // Mock data for common destinations
        if destinationLower.contains("paris") {
            return DestinationInfo(
                name: "Paris",
                country: "France",
                description: "Paris, the capital of France, is known as the City of Light. It's famous for the Eiffel Tower, Louvre Museum, and charming cafes.",
                weather: "Temperate, mild summers and cool winters",
                currency: "EUR (Euro)",
                timezone: "CET (UTC+1)"
            )
        } else if destinationLower.contains("tokyo") {
            return DestinationInfo(
                name: "Tokyo",
                country: "Japan",
                description: "Tokyo is Japan's bustling capital, mixing ultramodern and traditional. From neon-lit skyscrapers to historic temples.",
                weather: "Humid subtropical, hot summers and mild winters",
                currency: "JPY (Japanese Yen)",
                timezone: "JST (UTC+9)"
            )
        } else if destinationLower.contains("new york") || destinationLower.contains("nyc") {
            return DestinationInfo(
                name: "New York",
                country: "United States",
                description: "New York City is a vibrant metropolis known for its iconic skyline, Broadway shows, and diverse culture.",
                weather: "Humid subtropical, hot summers and cold winters",
                currency: "USD (US Dollar)",
                timezone: "EST (UTC-5)"
            )
        } else if destinationLower.contains("london") {
            return DestinationInfo(
                name: "London",
                country: "United Kingdom",
                description: "London is the capital of England, known for its rich history, royal palaces, and world-class museums.",
                weather: "Oceanic, mild temperatures year-round",
                currency: "GBP (British Pound)",
                timezone: "GMT (UTC+0)"
            )
        } else {
            // Generic destination info
            return DestinationInfo(
                name: destination,
                country: "Unknown",
                description: "Plan your visit to \(destination) and explore all it has to offer!",
                weather: nil,
                currency: nil,
                timezone: nil
            )
        }
    }
    
    // MARK: - JSON API Call Example
    
    func fetchJSONData<T: Decodable>(from endpoint: String, responseType: T.Type, completion: @escaping (Result<T, Error>) -> Void) {
        guard let url = URL(string: "\(baseURL)/\(endpoint)") else {
            completion(.failure(NSError(domain: "APIError", code: 400, userInfo: [NSLocalizedDescriptionKey: "Invalid URL"])))
            return
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        
        URLSession.shared.dataTask(with: request) { data, response, error in
            if let error = error {
                completion(.failure(error))
                return
            }
            
            guard let data = data else {
                completion(.failure(NSError(domain: "APIError", code: 400, userInfo: [NSLocalizedDescriptionKey: "No data received"])))
                return
            }
            
            do {
                let decoder = JSONDecoder()
                let result = try decoder.decode(T.self, from: data)
                completion(.success(result))
            } catch {
                completion(.failure(error))
            }
        }.resume()
    }
    
    // MARK: - XML API Call Example (if needed)
    
    func fetchXMLData(from endpoint: String, completion: @escaping (Data?) -> Void) {
        guard let url = URL(string: "\(baseURL)/\(endpoint)") else {
            completion(nil)
            return
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.setValue("application/xml", forHTTPHeaderField: "Accept")
        
        URLSession.shared.dataTask(with: request) { data, response, error in
            if error != nil {
                completion(nil)
                return
            }
            completion(data)
        }.resume()
    }
}

