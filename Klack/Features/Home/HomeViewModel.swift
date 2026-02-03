//
//  HomeViewModel.swift
//  Klack
//
//  Created by Adrian on 02/02/26.
//

import Foundation
import Combine

@MainActor
final class HomeViewModel: ObservableObject {

    // Published State
    @Published var movies: [Movie] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?

    //  Dependencies
    private let movieService: MovieService

    // Init
    init(movieService: MovieService = MovieService()) {
        self.movieService = movieService
    }

    // Public API
    func loadTrendingMovies() async {
        isLoading = true
        errorMessage = nil

        do {
            let movies = try await movieService.fetchMovies()
            self.movies = movies
        } catch {
            errorMessage = "Couldn't load movies"
        }

        isLoading = false
    }
}
