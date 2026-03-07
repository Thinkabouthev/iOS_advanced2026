import Foundation
import Combine

@MainActor
final class AlbumsViewModel: ObservableObject {

    @Published var albums: [Album] = []
    @Published var searchText: String = "Taylor Swift"
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?

    private let service: MusicServiceProtocol

    init(service: MusicServiceProtocol) {
        self.service = service
    }

    func loadAlbums() async {
        await searchAlbums()
    }

    func searchAlbums() async {
        isLoading = true
        errorMessage = nil

        do {
            let fetchedAlbums = try await service.searchAlbums(term: searchText.trimmingCharacters(in: .whitespacesAndNewlines))
            self.albums = fetchedAlbums
        } catch {
            self.errorMessage = error.localizedDescription
            self.albums = []
        }

        isLoading = false
    }
}
