import Foundation

struct Album: Identifiable, Codable, Hashable {
    let collectionId: Int
    let collectionName: String
    let artistName: String
    let artworkUrl100: String?
    let trackCount: Int?
    let releaseDate: String?

    var id: Int { collectionId }

    var artworkUrl600: String {
        (artworkUrl100 ?? "").replacingOccurrences(of: "100x100", with: "600x600")
    }

    var yearText: String {
        guard let releaseDate,
              let year = releaseDate.split(separator: "-").first else {
            return "Unknown year"
        }
        return String(year)
    }
}
