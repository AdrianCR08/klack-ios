//
//  ContentView.swift
//  Klack
//
//  Created by Adrian on 01/02/26.
//

import SwiftUI

struct HomeView: View {
    @StateObject private var viewModel = HomeViewModel()

    var body: some View {
        NavigationView {
            Group {
                if viewModel.isLoading {
                    ProgressView("Loading movies...")
                } else if let error = viewModel.errorMessage {
                    Text(error)
                        .foregroundColor(.red)
                } else {
                    List(viewModel.movies) { movie in
                        Text(movie.title)
                    }
                }
            }
            .navigationTitle("Trending Movies")
        }
        .task {
            await viewModel.loadTrendingMovies()
        }
    }
}

#Preview {
    HomeView()
}
