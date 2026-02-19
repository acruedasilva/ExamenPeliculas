//
//  ApiData.swift
//  examen
//
//  Created by Tardes on 17/2/26.
//

import Foundation

struct Movie: Codable {
    let title: String
    let year: String
    let imdbID: String
    let type: String
    let poster: String

    enum CodingKeys: String, CodingKey {
        case title = "Title"
        case year = "Year"
        case imdbID
        case type = "Type"
        case poster = "Poster"
    }
}

struct MovieDetail: Codable {
    let title: String
    let year: String
    let imdbID: String
    let poster: String
    let plot: String
    let runtime: String
    let director: String
    let genre: String
    let country: String
    
    enum CodingKeys: String, CodingKey {
        case title = "Title"
        case year = "Year"
        case imdbID
        case poster = "Poster"
        case plot = "Plot"
        case runtime = "Runtime"
        case director = "Director"
        case genre = "Genre"
        case country = "Country"
    }
    
}

struct OmbdResponse: Codable {
    let search: [Movie]
    let totalResults: String?
    let response: String

    enum CodingKeys: String, CodingKey {
        case search = "Search"
        case totalResults
        case response = "Response"
    }
}
