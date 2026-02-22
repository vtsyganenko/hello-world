//
//  data.swift
//  DogImages
//
//  Created by Виталий Цыганенко on 10.02.2026.
//

import Foundation

let dogImageEndpoint = "https://dog.ceo/api/breeds/image/random"

struct DogImageResponse : Decodable {
    let message : String    // link
    let status : String     // "success"
}
