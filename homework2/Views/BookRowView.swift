import SwiftUI

struct BookRowView: View {
    
    let book: BookModel
    @EnvironmentObject private var favorites: FavoritesViewModel
    
    var body: some View {
        HStack {
            VStack(alignment: .leading) {
                Text(book.bookTitle)
                    .font(.body)
                
                Text(book.bookAuthor)
                    .font(.caption)
                    .foregroundColor(.gray)
            }
            
            Spacer()
            
            Button(action: {
                favorites.toggleFavoriteBook(book: book)
            }) {
                Image(systemName: book.isFavorite ? "heart.fill" : "heart")
                    .foregroundColor(book.isFavorite ? .red : .gray)
            }
        }
        .padding(.vertical, 4)
    }
}


#if canImport(SwiftUI)
#Preview {
    BookRowView(
        book: BookModel(
            id: 1,
            bookTitle: "1984",
            bookAuthor: "George Orwell",
            isFavorite: true
        )
    )
    .environmentObject(FavoritesViewModel())
    .padding()
    .previewLayout(.sizeThatFits)
}
#endif