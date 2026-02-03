//
//  Config.swift
//  Klack
//
//  Created by Adrian on 02/02/26.
//

import Foundation

enum Config {
    static let baseURL = "https://api.themoviedb.org/3"
    
    static let tmdbBearerToken: String = {
        guard let token = Bundle.main.object(forInfoDictionaryKey: "ApiKey") as? String else {
            fatalError("API_KEY no encontrada en Info.plist")
        }
        return token
    }()
}
