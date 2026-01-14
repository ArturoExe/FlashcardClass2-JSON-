import SwiftUI

struct DeckListView: View {
    @EnvironmentObject var store: DeckStore
    @State private var showingAddDeck = false

    var body: some View {
        List {
            Section("Decks") {
                ForEach(store.decks) { deck in
                    NavigationLink {
                        DeckDetailView(deckID: deck.id)
                    } label: {
                        VStack(alignment: .leading, spacing: 4) {
                            Text(deck.name).font(.headline)
                            Text("\(deck.cards.count) cards")
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }
                    }
                }
                .onDelete(perform: store.deleteDeck) // ✅ MUST be on ForEach
            }
        }
        .navigationTitle("Flashcards")
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                EditButton() // ✅ shows delete controls
            }
            ToolbarItem(placement: .topBarTrailing) {
                Button { showingAddDeck = true } label: {
                    Image(systemName: "plus")
                }
            }
            ToolbarItem(placement: .topBarTrailing) {
                NavigationLink { SettingsView() } label: {
                    Image(systemName: "gear")
                }
            }
        }
        .sheet(isPresented: $showingAddDeck) {
            AddDeckView()
        }
    }
}
