//
//  ViewModel.swift
//  DogImages
//
//  Created by Виталий Цыганенко on 11.02.2026.
//

import SwiftUI

class ViewModel : ObservableObject {
    
    @Published private(set) var imageData : Data? = nil
    @Published private(set) var lastRequestFailed: Bool = false
    @Published private(set) var isLoading: Bool = false
    
    func makeRequest() {
        isLoading = true
        lastRequestFailed = false
        imageData = nil
        
        performDogImageRequest() { [weak self] result in
            guard let self = self else { return }
            self.isLoading = false
            switch result {
            case .success(let data):
                self.imageData = data
            case .failure(let error):
                self.lastRequestFailed = true
                print("performDogImageRequest error: \(error.localizedDescription)")
            }
        }
    }
    
}
