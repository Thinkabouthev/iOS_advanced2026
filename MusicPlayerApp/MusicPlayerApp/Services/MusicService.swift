import Foundation

protocol MusicServiceProtocol {
    func searchAlbums(term: String) async throws -> [Album]
    func fetchTracks(collectionId: Int) async throws -> [Track]
}

final class MusicService: MusicServiceProtocol {

    private let session: URLSession

    init(session: URLSession = .shared) {
        self.session = session
    }

    func searchAlbums(term: String) async throws -> [Album] {
        let encodedTerm = term.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? "Taylor Swift"
        let urlString = "https://itunes.apple.com/search?term=\(encodedTerm)&entity=album&limit=25"

        guard let url = URL(string: urlString) else {
            throw NetworkError.invalidURL
        }

        let (data, response) = try await session.data(from: url)
        try validate(response: response)

        let decoded = try JSONDecoder().decode(AlbumSearchResponse.self, from: data)
        return decoded.results
    }

    func fetchTracks(collectionId: Int) async throws -> [Track] {
        let urlString = "https://itunes.apple.com/lookup?id=\(collectionId)&entity=song"

        guard let url = URL(string: urlString) else {
            throw NetworkError.invalidURL
        }

        let (data, response) = try await session.data(from: url)
        try validate(response: response)

        let decoded = try JSONDecoder().decode(TrackLookupResponse.self, from: data)

        let tracks = decoded.results.compactMap { item -> Track? in
            guard item.wrapperType == "track",
                  let trackId = item.trackId,
                  let trackName = item.trackName,
                  let artistName = item.artistName else {
                return nil
            }

            return Track(
                trackId: trackId,
                trackName: trackName,
                artistName: artistName,
                collectionName: item.collectionName,
                trackNumber: item.trackNumber,
                trackTimeMillis: item.trackTimeMillis,
                previewUrl: item.previewUrl,
                artworkUrl100: item.artworkUrl100
            )
        }

        return tracks
    }

    private func validate(response: URLResponse) throws {
        guard let httpResponse = response as? HTTPURLResponse,
              200...299 ~= httpResponse.statusCode else {
            throw NetworkError.invalidResponse
        }
    }
}

enum NetworkError: Error, LocalizedError {
    case invalidURL
    case invalidResponse

    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "Invalid URL."
        case .invalidResponse:
            return "Invalid server response."
        }
    }
}

private struct AlbumSearchResponse: Codable {
    let resultCount: Int
    let results: [Album]
}

private struct TrackLookupResponse: Codable {
    let resultCount: Int
    let results: [TrackLookupItem]
}

private struct TrackLookupItem: Codable {
    let wrapperType: String?
    let trackId: Int?
    let trackName: String?
    let artistName: String?
    let collectionName: String?
    let trackNumber: Int?
    let trackTimeMillis: Int?
    let previewUrl: String?
    let artworkUrl100: String?
}
