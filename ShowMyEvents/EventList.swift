//
//  EventList.swift
//  ShowMyEvents
//
//  Created by Aakif on 2025-10-31.
//

import SwiftUI

struct EventList: View {
    @StateObject private var viewModel = EventViewModel()
        
        var body: some View {
            NavigationView {
                        List(viewModel.events) { event in
                            NavigationLink(destination: EventDetail(event: event)) {
                                HStack {
                                    VStack(alignment: .leading, spacing: 6) {
                                        Text(event.name)
                                            .font(.headline)
                                        Text(event.locale)
                                            .font(.subheadline)
                                            .foregroundColor(.gray)
                                    }
//                                    Spacer()
//                                    Image(systemName: "chevron.right") // small arrow icon
//                                        .foregroundColor(.gray)
                                }
                                .padding(.vertical, 8)
                            }
                        }
                        .navigationTitle("Events")
                        .onAppear {
                            Task {
                                await viewModel.loadEvents()
                            }
                        }
                    }
                }
}

#Preview {
    EventList()
}
