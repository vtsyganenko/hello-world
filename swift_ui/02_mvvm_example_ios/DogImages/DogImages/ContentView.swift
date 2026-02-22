//
//  ContentView.swift
//  DogImages
//
//  Created by Виталий Цыганенко on 16.02.2026.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = ViewModel()
    @State private var beforeFirstRequest = true
    
    private var isLoading: Bool {
        viewModel.status == .requestInProgress
    }
    
    @ViewBuilder
    private var imageView: some View {
        switch(viewModel.status) {
        case .ready:
            if (beforeFirstRequest) {
                Image(systemName: "dog")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .background(Color.white)
                    .border(Color.black, width: 2)
            } else {
                if let data = viewModel.imageData, let image = UIImage(data: data) {
                    Image(uiImage: image)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .border(Color.black, width: 2)
                }
            }
            
        case .requestInProgress:
            ZStack {
                Image(systemName: "dog")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .background(Color.white)
                    .opacity(0.5)
                ProgressView()
                    .controlSize(.large)
                    .background(Color.white)
                    .scaleEffect(2.0)
            }
            
        case .lastRequestFailed:
            Image(systemName: "exclamationmark.triangle")
                .resizable()
                .aspectRatio(contentMode: .fit)
                .background(Color.white)
                .opacity(0.5)
        }
    }
    
    var body: some View {
        ZStack() {
            Image("Paw Print Wallpaper")
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()
                .opacity(0.5)
                
            VStack() {
                Spacer()
                imageView
                Spacer()
                Button(action: {
                    if beforeFirstRequest { beforeFirstRequest = false }
                    viewModel.makeRequest()
                }) {
                    Text("Next")
                        .font(.title)
                        .frame(maxWidth: .infinity) // 1. Занимает всё пространство
                        .padding()                  // 2. Внутренние отступы (высота)
                        .background(isLoading ? Color.gray : Color.black)    // 3. Цвет фона
                        .foregroundColor(.white)    // 4. Цвет текста
                        .cornerRadius(10)           // 5. Скругление
                }
                .padding(.horizontal) // Отступ от краев экрана
                .disabled(isLoading)
            }
        }
    }
    
    
}

#Preview {
    ContentView()
}
