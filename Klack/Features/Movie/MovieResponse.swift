//
//  MovieResponse.swift
//  Klack
//
//  Created by Adrian on 02/02/26.
//

import Foundation

struct MovieResponse: Decodable {
    let page: Int
    let results: [Movie]
}
