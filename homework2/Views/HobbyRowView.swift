//
// HobbyRowView.swift : Favorites
//
// Copyright © 2025 Auburn University.
// All Rights Reserved.


import SwiftUI

struct HobbyRowView: View {
    
    let hobby: HobbyModel
    @EnvironmentObject private var favorites: FavoritesViewModel
    
    var body: some View {
        HStack {
            Text(hobby.hobbyIcon)
                .font(.title2)
            Text(hobby.hobbyName)
                .font(.body)
            
            Spacer()
            
            Button(action: {
                favorites.toggleFavoriteHobby(hobby: hobby)
            }) {
                Image(systemName: hobby.isFavorite ? "heart.fill" : "heart")
                    .foregroundColor(hobby.isFavorite ? .red : .gray)
            }
        }
        .padding(.vertical, 4)
    }
}

#if canImport(SwiftUI)
#Preview {
    HobbyRowView(
        hobby: HobbyModel(
            id: 1,
            hobbyName: "Hiking",
            hobbyIcon: "🥾",
            isFavorite: true
        )
    )
    .environmentObject(FavoritesViewModel())
    .previewLayout(.sizeThatFits)
    .padding()
}
#endif