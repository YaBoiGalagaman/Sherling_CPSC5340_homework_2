//
// SettingsView.swift : Favorites
//
// Copyright © 2025 Auburn University.
// All Rights Reserved.


import SwiftUI

struct SettingsView: View {
    
    @AppStorage("isDarkMode") private var isDarkMode: Bool = false
    @EnvironmentObject private var favoritesViewModel: FavoritesViewModel
    @State private var showResetAlert: Bool = false
    
    var body: some View {
        NavigationView {
            Form {
                Section(header : Text("Appearance")) {
                    Toggle(isOn: $isDarkMode) {
                        Label("Dark Mode", systemImage: "moon.fill")
                    }
                }
                Section {
                    Button(action: {
                        showResetAlert = true
                    }) {
                        Label("Clear All Favorites", systemImage: "trash")
                    }
                    .alert(isPresented: $showResetAlert) {
                        Alert(
                            title: Text("Are you sure you want to clear all favorites?"),
                            message: Text("All favorites will be deleted."),
                            primaryButton: .destructive(Text("Clear")) {
                                favoritesViewModel.clearAllFavorites()
                            },
                            secondaryButton: .cancel()
                        )
                    }
                }
            }
            .navigationTitle("Settings")
        }
    }
}

#if canImport(SwiftUI)
#Preview {
    SettingsView()
        .environmentObject(FavoritesViewModel())
}
#endif
