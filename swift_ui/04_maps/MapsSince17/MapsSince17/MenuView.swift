//
//  MenuView.swift
//  MapsSince17
//
//  Created by Виталий Цыганенко on 12.04.2026.
//

import SwiftUI

struct MenuView: View {
    @State private var showSimpleMapView = false
    @State private var showUserPositionView = false
    @State private var showMapWithPositionAndSpan = false
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                Button("Simple map") { showSimpleMapView = true }
                    .buttonStyle(.borderedProminent)
                Button("User position map") { showUserPositionView = true }
                    .buttonStyle(.borderedProminent)
                Button("Map with position and span") { showMapWithPositionAndSpan = true }
                    .buttonStyle(.borderedProminent)
            }
            .navigationDestination(isPresented: $showSimpleMapView, destination: { SimpleMapView() })
            .navigationDestination(isPresented: $showUserPositionView, destination: { UserPositionView() })
            .navigationDestination(isPresented: $showMapWithPositionAndSpan, destination: { MapWithPositionAndSpan() })
        }
    }
}

#Preview {
    MenuView()
}
