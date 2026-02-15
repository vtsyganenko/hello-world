//
//  BaseRequest.swift
//  DogImages
//
//  Created by Виталий Цыганенко on 11.02.2026.
//

import Foundation

let requestTimeout = 10.0

func performBaseRequest(from urlString: String, completion: @escaping (Result<Data, Error>) -> Void) {
    guard let url = URL(string: urlString) else {
        let urlError = NSError(
            domain: "Network",
            code: -2,
            userInfo: [NSLocalizedDescriptionKey: "performBaseRequest to \(urlString); Invalid URL string"]
        )
        completion(.failure(urlError))
        return
    }
    var request = URLRequest(url: url)
    request.timeoutInterval = requestTimeout
    URLSession.shared.dataTask(with: request) { data, response, error in
        // error handling
        if let error = error {
            DispatchQueue.main.async {
                completion(.failure(error))
            }
            return
        }
        
        // data check
        guard let data = data else {
            DispatchQueue.main.async {
                let noDataError = NSError(
                    domain: "Network",
                    code: -1,
                    userInfo: [NSLocalizedDescriptionKey: "performBaseRequest to \(urlString); no data"]
                )
                completion(.failure(noDataError))
            }
            return
        }
        
        // success
        DispatchQueue.main.async {
            completion(.success(data))
        }
    }.resume()
}
