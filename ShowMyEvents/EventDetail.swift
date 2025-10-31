//
//  EventDetail.swift
//  ShowMyEvents
//
//  Created by Aakif on 2025-10-31.
//

import SwiftUI

struct EventDetail: View {
    let event: Event
    var body: some View {
        VStack(alignment:.leading, spacing: 20){
            Text(event.name)
                .font(.largeTitle)
                .bold()
            
            if let firstImage = event.images.first {
                            AsyncImage(url: URL(string: firstImage.url)) { phase in
                                switch phase {
                                case .empty:
                                    ProgressView()
                                        .frame(height: 200)
                                case .success(let image):
                                    image
                                        .resizable()
                                        .aspectRatio(contentMode: .fit)
                                        .frame(maxWidth: .infinity)
                                        .cornerRadius(10)
                                case .failure(_):
                                    Text("Failed to load image")
                                        .foregroundColor(.red)
                                        .frame(height: 200)
                                @unknown default:
                                    EmptyView()
                                }
                            }
                        } else {
                            Text("No images found")
                                .italic()
                                .foregroundColor(.gray)
                        }
                        
                        // Event Locale
                        Text("Locale: \(event.locale)")
                            .font(.headline)
                                    
            
            Spacer()
        }
        .padding()
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    EventDetail(event: .init(id: "1", name: "abc", type: "cde", locale: "efg", images: []))
}
