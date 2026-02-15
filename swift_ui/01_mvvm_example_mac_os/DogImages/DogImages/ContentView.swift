//
//  ContentView.swift
//  DogImages
//
//  Created by Виталий Цыганенко on 10.02.2026.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = ViewModel()
    
    var body: some View {
        VStack {
            Spacer()
            imageView
            Spacer()
            HStack {
                Button("Request photo") {
                    viewModel.makeRequest()
                }
                .disabled(viewModel.isLoading)
                Button("Close") {
                    NSApp.terminate(self)
                }
            }
        }
        .padding()
    }
    
    @ViewBuilder
    private var imageView: some View {
        if viewModel.isLoading {
            ProgressView()
                .controlSize(.large)
        } else if let data = viewModel.imageData, let nsImage = NSImage(data: data) {
            Image(nsImage: nsImage)
                .resizable()
                .aspectRatio(contentMode: .fit)
        } else if (viewModel.lastRequestFailed) {
            Image(systemName: "exclamationmark.triangle")
                .resizable()
                .aspectRatio(contentMode: .fit)
                .opacity(0.3)
        } else {
            Image(systemName: "dog")
                .resizable()
                .aspectRatio(contentMode: .fit)
        }
    }
}

#Preview {
    ContentView()
}
