//
//  DogImageRequest.swift
//  DogImages
//
//  Created by Виталий Цыганенко on 11.02.2026.
//

import Foundation

func performDogImageRequest(completion: @escaping (Result<Data, Error>) -> Void) {
    performBaseRequest(from: dogImageEndpoint, completion: { result in
        switch result {
            case .success(let data):
                do {
                    let dogImageResponse = try JSONDecoder().decode(DogImageResponse.self, from: data)
                    guard dogImageResponse.status == "success" else {
                        let apiError = NSError(
                            domain: "Network",
                            code: -1,
                            userInfo: [NSLocalizedDescriptionKey: "performDogImageRequest: status is \(dogImageResponse.status)"]
                        )
                        completion(.failure(apiError))
                        return
                    }

                    performBaseRequest(from: dogImageResponse.message) { result in
                        switch result {
                            case .success(let imageData):
                                completion(.success(imageData))
                            case .failure(let error):
                                completion(.failure(error))
                        }
                    }
                    
                } catch {
                    // error from exception
                    completion(.failure(error))
                }
            case .failure(let error):
                completion(.failure(error))
        }
    })
}
