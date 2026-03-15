//
//  TripView.swift
//  NavigationStackExample
//
//  Created by Виталий Цыганенко on 14.03.2026.
//

import SwiftUI

struct TripView: View {
    var trip: Trip
    
    @State private var showFullText = false
    
    private struct IdentifiableString: Identifiable {
        let id: String
    }
    @State private var photoToShow: IdentifiableString? = nil
    
    var body: some View {
        VStack {
            HStack {
                Spacer()
                Text(trip.destination)
                    .font(.largeTitle)
                    .bold()
                Spacer()
                Image(trip.coatOfArms)
                    .resizable()
                    .scaledToFit()
                    .frame(width:100, height:100)
                Spacer()
            }
            .padding(.bottom, 10)
            
            Text("Продолжительность тура (в сутках): \(trip.duration)")
                .font(.title3)
                .padding(.bottom, 10)
            
            Text(trip.description)
                .font(.system(.body, design: .serif))
                .italic()
                .lineSpacing(8)
                .lineLimit(3)
            Button("Читать далее") {
                showFullText = true
            }
            
            List(trip.photos, id: \.self) { photo in
                HStack {
                    Spacer()
                    Image(photo)
                        .resizable()
                        .scaledToFit()
                        .frame(height:200)
                        .padding(.bottom, 5)
                        .onTapGesture {
                            photoToShow = IdentifiableString(id: photo)
                        }
                    Spacer()
                }
            }
            
        }
        .padding()
        .sheet(isPresented: $showFullText) {
            FullTextView(text: trip.description)
                .padding()
                .presentationDetents([.medium])
        }
        .fullScreenCover(item: $photoToShow) { photoName in
            PhotoView(photoName: photoName.id)
        }
    }
}

#Preview {
    TripView(trip: tripData[0])
}

struct FullTextView: View {
    let text: String
    
    // variable for closing the sheet
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        VStack {
            Text(text)
                .font(.system(.body, design: .serif))
                .italic()
                .lineSpacing(8)
            Spacer()
            Button("Закрыть") {
                dismiss()
            }
        }
    }
}

struct PhotoView: View {
    let photoName: String
    
    // variable for closing the sheet
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.ignoresSafeArea()
                ScrollView([.horizontal, .vertical], showsIndicators: true) {
                    Image(photoName)
                        .fixedSize()
                }
                .defaultScrollAnchor(.center)
            }
            .toolbar {
                ToolbarItem(placement: .bottomBar, content: {
                    Button("Закрыть") {
                        dismiss()
                    }
                })
            }
        }
    }
}

#Preview {
    PhotoView(photoName: "pskov_1")
}
