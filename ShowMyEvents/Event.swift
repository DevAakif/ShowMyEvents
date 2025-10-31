//
//  Event.swift
//  ShowMyEvents
//
//  Created by Aakif on 2025-10-30.
//

import Foundation

struct EventImage: Codable {
    let url: String
    let width: Int
    let height: Int
}

struct Event: Codable, Identifiable {
    let id: String
    let name: String
    let type: String
    let locale: String
    let images: [EventImage]
}

struct EmbeddedResponse: Codable {
    let events: [Event]
}

struct APIResponse: Codable {
    let _embedded: EmbeddedResponse
}
