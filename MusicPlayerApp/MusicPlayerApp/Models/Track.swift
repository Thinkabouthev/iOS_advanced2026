import Foundation

struct Track: Identifiable, Codable, Hashable {
    let trackId: Int
    let trackName: String
    let artistName: String
    let collectionName: String?
    let trackNumber: Int?
    let trackTimeMillis: Int?
    let previewUrl: String?
    let artworkUrl100: String?

    var id: Int { trackId }

    var artworkUrl600: String {
        (artworkUrl100 ?? "").replacingOccurrences(of: "100x100", with: "600x600")
    }

    var durationText: String {
        guard let trackTimeMillis else { return "--:--" }
        let totalSeconds = trackTimeMillis / 1000
        let minutes = totalSeconds / 60
        let seconds = totalSeconds % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }
}
