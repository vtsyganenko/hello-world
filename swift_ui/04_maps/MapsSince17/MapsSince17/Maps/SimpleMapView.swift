//
//  SimpleMapView.swift
//  MapsSince17
//
//  Created by Виталий Цыганенко on 12.04.2026.
//

import SwiftUI
import MapKit

struct SimpleMapView: View {
    
    var body: some View {
        VStack {
            Map()
        }
        .padding()
    }
}

#Preview {
    SimpleMapView()
}
