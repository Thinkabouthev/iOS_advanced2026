import SwiftUI
struct FavoriteItem: Identifiable {
    let id = UUID()
    let title: String
    let subtitle: String
    let emoji: String
}
struct ContentView: View {
    @State private var actionMovies: [FavoriteItem] = [
        FavoriteItem(title: "Kingsman: The Secret Service", subtitle: "2014  Action", emoji: "🎩"),
        FavoriteItem(title: "The Dark Knight", subtitle: "2008  Superhero", emoji: "🦇"),
        FavoriteItem(title: "Mad Max: Fury Road", subtitle: "2015  Action", emoji: "🚗"),
        FavoriteItem(title: "Gladiator", subtitle: "2000  Epic", emoji: "⚔️"),
        FavoriteItem(title: "Léon: The Professional", subtitle: "1994 • Crime", emoji: "💥"),
        FavoriteItem(title: "The Matrix", subtitle: "1999  Sci-Fi", emoji: "💊"),
        FavoriteItem(title: "Avengers: Endgame", subtitle: "2019  Marvel", emoji: "🛡️"),
        FavoriteItem(title: "Shrek", subtitle: "2001  Legend", emoji: "🧌"),
        FavoriteItem(title: "Top Gun: Maverick", subtitle: "2022  Action", emoji: "✈️"),
        FavoriteItem(title: "Deadpool", subtitle: "2016 Action Comedy", emoji: "🗡️")
    ]
    
    @State private var romanceMovies: [FavoriteItem] = [
        FavoriteItem(title: "Titanic", subtitle: "1997  Romance", emoji: "🚢"),
        FavoriteItem(title: "Red white and royal blue", subtitle: "2023  Comedy", emoji: "👑"),
        FavoriteItem(title: "La La Land", subtitle: "2016  Musical", emoji: "🎹"),
        FavoriteItem(title: "Pride & Prejudice", subtitle: "2005  Period", emoji: "💌"),
        FavoriteItem(title: "Bridgerton", subtitle: "2020  Romance", emoji: "📖"),
        FavoriteItem(title: "The Princess Diaries", subtitle: "2001  Teen-Romance", emoji: "🌤️"),
        FavoriteItem(title: "Call Me by Your Name", subtitle: "2017  Drama", emoji: "🍑"),
        FavoriteItem(title: "She's the man", subtitle: "2006  Romance", emoji: "⚽️"),
        FavoriteItem(title: "Two Weeks Notice", subtitle: "2002  Comedy", emoji: "⭐️"),
        FavoriteItem(title: "Another Cinderella Story", subtitle: "2008  Family", emoji: "💍")
    ]
    

    @State private var thrillerMovies: [FavoriteItem] = [
        FavoriteItem(title: "The art of Sarah", subtitle: "2026  K-Drama", emoji: "👜"),
        FavoriteItem(title: "Supernatural", subtitle: "2005  LEGEND", emoji: "👻"),
        FavoriteItem(title: "Black Swan", subtitle: "2010  Psychological", emoji: "🦢"),
        FavoriteItem(title: "Se7en", subtitle: "1995  Crime", emoji: "🔎"),
        FavoriteItem(title: "Fight Club", subtitle: "1999  Drama", emoji: "🥊"),
        FavoriteItem(title: "The Silence of the Lambs", subtitle: "1991  Thriller", emoji: "🩸"),
        FavoriteItem(title: "Prisoners", subtitle: "2013  Crime", emoji: "⛓️"),
        FavoriteItem(title: "Joker", subtitle: "2019  Drama", emoji: "🤡"),
        FavoriteItem(title: "American Psycho", subtitle: "2000  Thriller", emoji: "🪓"),
        FavoriteItem(title: "Parasite", subtitle: "2019  Drama", emoji: "🏠")
    ]
    
    @State private var fantasyMovies: [FavoriteItem] = [
        FavoriteItem(title: "Harry Potter", subtitle: "2001  Fantasy", emoji: "🪄"),
        FavoriteItem(title: "Lord of the Rings", subtitle: "2001  Epic Fantasy", emoji: "🧙‍♂️"),
        FavoriteItem(title: "Interstellar", subtitle: "2014  Sci-Fi", emoji: "🚀"),
        FavoriteItem(title: "Coraline", subtitle: "2009 • Fantasy", emoji: "🧵"),
        FavoriteItem(title: "Dune", subtitle: "2021  Sci-Fi", emoji: "🏜️"),
        FavoriteItem(title: "Doctor Strange", subtitle: "2016  Marvel", emoji: "✨"),
        FavoriteItem(title: "Star Wars", subtitle: "1977  Sci-Fi", emoji: "🌌"),
        FavoriteItem(title: "The Hunger Games", subtitle: "2012  Dystopia", emoji: "🏹"),
        FavoriteItem(title: "The Chronicles of Narnia", subtitle: "2005  Fantasy", emoji: "🦁"),
        FavoriteItem(title: "Ready Player One", subtitle: "2018  Sci-Fi", emoji: "🎮")
    ]
    var body: some View {
        NavigationStack {
            List {
                Section("Action") {
                    ForEach(actionMovies) { item in
                        RowView(item: item)
                    }
                }
                    
                Section("Romance") {
                    ForEach(romanceMovies) { item in
                        RowView(item: item)
                    }
                }

                Section("Psychological") {
                    ForEach(thrillerMovies) { item in
                        RowView(item: item)
                    }
                }

                Section("Fantasy / Sci-Fi") {
                    ForEach(fantasyMovies) { item in
                        RowView(item: item)
                    }
                }
            }
            .navigationTitle("My Favorites")
        }
    }
}

struct RowView: View {
    let item: FavoriteItem
    var body: some View {
        HStack(spacing: 12) {
            Text(item.emoji)
                .font(.largeTitle)
                
            VStack(alignment: .leading) {
                Text(item.title)
                    .font(.headline)
                    
                Text(item.subtitle)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
        }
        .padding(.vertical, 4)
    }
}


#Preview {
    ContentView()
}
