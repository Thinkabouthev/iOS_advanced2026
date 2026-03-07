import UIKit
import SwiftUI

final class AppRouter {

    let navigationController: UINavigationController
    private let musicService: MusicServiceProtocol

    init(
        navigationController: UINavigationController,
        musicService: MusicServiceProtocol = MusicService()
    ) {
        self.navigationController = navigationController
        self.musicService = musicService
    }

    func start() {
        let viewModel = AlbumsViewModel(service: musicService)

        let view = AlbumsView(
            viewModel: viewModel,
            onAlbumTap: { [weak self] album in
                self?.showTracks(for: album)
            }
        )

        let hostingController = UIHostingController(rootView: view)
        hostingController.title = "Albums"

        navigationController.setViewControllers([hostingController], animated: false)
    }

    func showTracks(for album: Album) {
        let viewModel = TracksViewModel(album: album, service: musicService)

        let view = TracksView(
            viewModel: viewModel,
            onTrackTap: { [weak self] tracks, currentIndex in
                self?.showPlayer(for: tracks, currentIndex: currentIndex)
            }
        )

        let hostingController = UIHostingController(rootView: view)
        hostingController.title = "Tracks"

        navigationController.pushViewController(hostingController, animated: true)
    }

    func showPlayer(for tracks: [Track], currentIndex: Int) {
        let viewModel = PlayerViewModel(tracks: tracks, currentIndex: currentIndex)

        let view = PlayerView(viewModel: viewModel)

        let hostingController = UIHostingController(rootView: view)
        hostingController.title = "Now Playing"

        navigationController.pushViewController(hostingController, animated: true)
    }
}
