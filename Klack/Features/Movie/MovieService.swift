//
//  MovieService.swift
//  Klack
//
//  Created by Adrian on 02/02/26.
//

import Foundation

final class MovieService {
    // Usamos las constantes centralizadas en Core/Configuration
    private let baseURL = Config.baseURL
    private let bearerToken = Config.tmdbBearerToken

    func fetchMovies() async throws -> [Movie] {
        let endpoint = "/discover/movie"
        let urlString = baseURL + endpoint
        
        guard let url = URL(string: urlString) else {
            throw URLError(.badURL)
        }

        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        // Inyectamos el token de forma segura
        request.setValue("Bearer \(bearerToken)", forHTTPHeaderField: "Authorization")

        let (data, response) = try await URLSession.shared.data(for: request)

        guard let httpResponse = response as? HTTPURLResponse,
              (200...299).contains(httpResponse.statusCode) else {
            throw URLError(.badServerResponse)
        }

        let decoded = try JSONDecoder().decode(MovieResponse.self, from: data)
        return decoded.results
    }
}
