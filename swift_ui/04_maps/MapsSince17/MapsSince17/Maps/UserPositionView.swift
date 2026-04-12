//
//  UserPositionView.swift
//  MapsSince17
//
//  Created by Виталий Цыганенко on 12.04.2026.
//

import SwiftUI
import MapKit

class LocationManager: NSObject, ObservableObject, CLLocationManagerDelegate {
    private let manager = CLLocationManager()
    
    override init() {
        super.init()
        manager.delegate = self
        // make request
        manager.requestWhenInUseAuthorization()
    }
}

struct UserPositionView: View {
    @StateObject private var locationManager = LocationManager()
    
    @State private var gpsPosition: MapCameraPosition = .userLocation(fallback: .automatic)
    
    var body: some View {
        VStack {
            Map(position: $gpsPosition)
        }
        .padding()
    }
}

#Preview {
    UserPositionView()
}
