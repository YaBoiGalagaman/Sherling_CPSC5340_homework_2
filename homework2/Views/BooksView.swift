import SwiftUI

struct BooksView: View {
    
    @Binding var searchText: String
    @EnvironmentObject private var favorites: FavoritesViewModel
    
    var body: some View {
        List {
            ForEach(filteredBooks()) { book in
                BookRowView(book: book)
            }
        }
    }
    
    private func filteredBooks() -> [BookModel] {
        if searchText.isEmpty {
            return favorites.books
        } else {
            return favorites.books.filter {
                $0.bookTitle.lowercased().contains(searchText.lowercased())
            }
        }
    }
}


#Preview {
    BooksView(searchText: .constant(""))
        .environmentObject(FavoritesViewModel())
}