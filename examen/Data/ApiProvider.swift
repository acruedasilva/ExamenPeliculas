//
//  ApiProvider.swift
//  examen
//
//  Created by Tardes on 17/2/26.
//

import Foundation

class ApiProvider {
    
    static func getMovieByTitle(imdbID: String) async -> MovieDetail? {
        let apiKey = "99bfcac1"
        guard let url = URL(string: "\(Constants.OMDB_BASE_URL)/?apikey=\(apiKey)&i=\(imdbID)") else { return nil }

        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        
        do {
            let (data, _) = try await URLSession.shared.data(for: request)

            /*if let str = String(data: data, encoding: .utf8) {
                print("Successfully decoded: \(str)")
            }*/
            
            let result = try JSONDecoder().decode(MovieDetail.self, from: data)
            return result
                
        } catch {
            print("Error al obtener o decodificar: \(error)")
            return nil
        }
    }
    
    static func getMovies(title: String) async -> [Movie] {
        let apiKey = "99bfcac1"
        guard let url = URL(string: "\(Constants.OMDB_BASE_URL)/?apikey=\(apiKey)&s=\(title)") else { return [] }

        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        
        do {
            let (data, _) = try await URLSession.shared.data(for: request)

            /*if let str = String(data: data, encoding: .utf8) {
                print("Successfully decoded: \(str)")
            }*/
            
            let result = try JSONDecoder().decode(OmbdResponse.self, from: data)
            return result.search
                
        } catch {
            print("Error al obtener o decodificar: \(error)")
            return []
        }
    }
    
}
