//
//  DogImagesApp.swift
//  DogImages
//
//  Created by Виталий Цыганенко on 10.02.2026.
//

import SwiftUI

@main
struct DogImagesApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .frame(minWidth: 600, maxWidth: 800, minHeight: 600, maxHeight: 800)
        }
        .windowResizability(.contentSize)
    }
}
