//
// FavoritesView.swift : Favorites
//
// Copyright © 2025 Auburn University.
// All Rights Reserved.


import SwiftUI

struct FavoritesView: View {
    
    @EnvironmentObject private var favorites: FavoritesViewModel
    
    var body: some View {
        NavigationView {
            List {
                
                // Cities
                let favoriteCities = favorites.cities.filter { $0.isFavorite }
                if !favoriteCities.isEmpty {
                    Section(header: Text("Cities")) {
                        ForEach(favoriteCities) { city in
                            CityCardView(city: city)
                        }
                    }
                }
                
                // Hobbies
                let favoriteHobbies = favorites.hobbies.filter { $0.isFavorite }
                if !favoriteHobbies.isEmpty {
                    Section(header: Text("Hobbies")) {
                        ForEach(favoriteHobbies) { hobby in
                            HobbyRowView(hobby: hobby)
                        }
                    }
                }
                
                // Books
                let favoriteBooks = favorites.books.filter { $0.isFavorite }
                if !favoriteBooks.isEmpty {
                    Section(header: Text("Books")) {
                        ForEach(favoriteBooks) { book in
                            BookRowView(book: book)
                        }
                    }
                }
            }
            .navigationTitle("Favorites")
        }
    }
}



#if canImport(SwiftUI)
#Preview {
    FavoritesView()
        .environmentObject(previewFavorites)
}
#endif