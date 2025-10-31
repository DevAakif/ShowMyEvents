//
//  EventViewModel.swift
//  ShowMyEvents
//
//  Created by Aakif on 2025-10-31.
//

import Foundation
import Combine

@MainActor
class EventViewModel: ObservableObject {
    @Published var events: [Event] = []   // UI listens to this array

    func loadEvents() async {
        guard let url = URL(string: "https://app.ticketmaster.com/discovery/v2/events.json?size=10&apikey={apikey}") else {
                    print("❌ Invalid URL")
                    return
                }
        
        do {
            // 1️⃣ Fetch raw data from the API
            let (data, _) = try await URLSession.shared.data(from: url)
            
            // 2️⃣ Decode it directly into your struct hierarchy
            let decoded = try JSONDecoder().decode(APIResponse.self, from: data)
            
            // 3️⃣ Extract the events array and assign to @Published
            self.events = decoded._embedded.events
            print("Successfull execution")
            //print(events)
        } catch {
            print("❌ Failed to load events:", error)
        }
    }
}
