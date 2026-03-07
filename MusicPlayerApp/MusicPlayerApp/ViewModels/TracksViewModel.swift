import Foundation
import Combine

@MainActor
final class TracksViewModel: ObservableObject {

    @Published var tracks: [Track] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?

    let album: Album
    private let service: MusicServiceProtocol

    init(album: Album, service: MusicServiceProtocol) {
        self.album = album
        self.service = service
    }

    func loadTracks() async {
        isLoading = true
        errorMessage = nil

        do {
            let fetchedTracks = try await service.fetchTracks(collectionId: album.collectionId)
            self.tracks = fetchedTracks
        } catch {
            self.errorMessage = error.localizedDescription
            self.tracks = []
        }

        isLoading = false
    }
}
