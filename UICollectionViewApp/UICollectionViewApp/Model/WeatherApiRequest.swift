//
//  WeatherApiRequest.swift
//  UICollectionViewApp
//
//  Created by Harshal Dhawad on 21/08/25.
//

import Foundation
import UIKit


//"location": {
//        "name": "New York",
//        "country": "United States of America",
//        "region": "New York",
//        "lat": "40.714",
//        "lon": "-74.006",
//        "timezone_id": "America/New_York",
//        "localtime": "2019-09-07 10:05",
//        "localtime_epoch": 1567850700,
//        "utc_offset": "-4.0"
//    },

//class WeatherApiRequest {
//    public func weaterReport(completion: @escaping (Result<Location, Error>) -> ()) {
//        let url = URL(string: "http://api.weatherstack.com/current?access_key=fbd4ecdf5cc8951f4d7b416d4a37ed69&query=New York")!
//        let request = URLRequest(url: url)
//        let task = URLSession.shared.dataTask(with: request) { data,_,error in
//            if let data = data {
//                do {
//                    let result = try JSONDecoder().decode(WeatherResponse.self, from: data)
//                    completion(.success(result.location))
//                } catch {
//                    print("Error")
//                    completion(.failure(error))
//                }
//            }
//        }
//        task.resume()
//    }
//}
//
//struct WeatherResponse: Codable {
//    let location: Location
//}
//
//struct Location: Codable {
//    let name: String?
//    let country: String?
//    let region: String?
//    let lat: String?
//    let lon: String?
//    let timezone_id: String?
//    let localtime: String?
//    let localtime_epoch: Int?
//    let utc_offset: String?
//}

import Foundation

// Top-level structure of the API response
struct WeatherResponse: Codable {
    let location: Location
}

struct Location: Codable {
    let name: String?
    let country: String?
    let region: String?
    let lat: String?
    let lon: String?
    let timezone_id: String?
    let localtime: String?
    let localtime_epoch: Int?
    let utc_offset: String?
}

class WeatherApiRequest {
    public func weaterReport(completion: @escaping (Result<Location, Error>) -> ()) {
        // You need to replace 'YOUR_API_KEY' with a valid key and provide a query parameter like 'query=New York'
        let urlString = "https://api.weatherstack.com/current?access_key=fbd4ecdf5cc8951f4d7b416d4a37ed69&query=NEW YORK"
        guard let url = URL(string: urlString) else {
            completion(.failure(NSError(domain: "Invalid URL", code: 0, userInfo: nil)))
            return
        }
        
        let task = URLSession.shared.dataTask(with: url) { data, response, error in
            if let error = error {
                completion(.failure(error))
                return
            }
            
            guard let data = data else {
                completion(.failure(NSError(domain: "No data received", code: 0, userInfo: nil)))
                return
            }
            
            do {
                let result = try JSONDecoder().decode(WeatherResponse.self, from: data)
                completion(.success(result.location))
            } catch {
                print("Decoding Error: \(error)")
                completion(.failure(error))
            }
        }
        task.resume()
    }
}
