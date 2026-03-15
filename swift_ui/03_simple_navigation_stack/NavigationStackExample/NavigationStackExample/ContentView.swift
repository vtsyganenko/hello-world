//
//  ContentView.swift
//  NavigationStackExample
//
//  Created by Виталий Цыганенко on 14.03.2026.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            List(tripData) { trip in
                NavigationLink(destination: TripView(trip: trip), label: {
                    HStack {
                        Image(trip.photos[0])
                            .resizable()
                            .scaledToFill()
                            .frame(width: 80, height: 80)
                            .clipped()
                            .cornerRadius(8)
                        VStack {
                            Text(trip.destination)
                                .font(.title2)
                                .padding(5)
                            Text("Продолжительность тура: \(trip.duration)")
                        }
                    }
                })
            }
            .navigationTitle("Путешествия")
        }
    }
}

#Preview {
    ContentView()
}
