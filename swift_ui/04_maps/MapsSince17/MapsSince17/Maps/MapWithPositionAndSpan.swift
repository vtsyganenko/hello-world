//
//  MapWithPositionAndSpan.swift
//  MapsSince17
//
//  Created by Виталий Цыганенко on 12.04.2026.
//

import SwiftUI
import MapKit

struct MapWithPositionAndSpan: View {
    @State private var position: MapCameraPosition = .region(MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: 56.3269, longitude: 44.0075),
        span: MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01)
    ))
    
    var body: some View {
        Map(position: $position)
    }
}

#Preview {
    MapWithPositionAndSpan()
}
