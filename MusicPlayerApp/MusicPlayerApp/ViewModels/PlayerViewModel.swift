import Foundation
import AVFoundation
import Combine

@MainActor
final class PlayerViewModel: ObservableObject {

    @Published var currentTrack: Track
    @Published var currentIndex: Int
    @Published var isPlaying: Bool = false
    @Published var progress: Double = 0.0
    @Published var currentTimeText: String = "0:00"
    @Published var durationText: String = "0:00"

    let tracks: [Track]

    private var player: AVPlayer?
    private var timeObserver: Any?

    init(tracks: [Track], currentIndex: Int) {
        self.tracks = tracks
        self.currentIndex = currentIndex
        self.currentTrack = tracks[currentIndex]
        setupPlayerForCurrentTrack()
    }

    deinit {
        if let timeObserver {
            player?.removeTimeObserver(timeObserver)
        }
    }

    func togglePlayPause() {
        guard let player else { return }

        if isPlaying {
            player.pause()
            isPlaying = false
        } else {
            player.play()
            isPlaying = true
        }
    }

    func seek(to value: Double) {
        guard let player,
              let duration = player.currentItem?.duration else { return }

        let durationSeconds = CMTimeGetSeconds(duration)
        guard durationSeconds.isFinite, durationSeconds > 0 else { return }

        let newTime = durationSeconds * value
        let cmTime = CMTime(seconds: newTime, preferredTimescale: 600)
        player.seek(to: cmTime)
        progress = value
    }

    func playNextTrack() {
        guard currentIndex < tracks.count - 1 else { return }
        currentIndex += 1
        currentTrack = tracks[currentIndex]
        setupPlayerForCurrentTrack(autoPlay: true)
    }

    func playPreviousTrack() {
        guard currentIndex > 0 else { return }
        currentIndex -= 1
        currentTrack = tracks[currentIndex]
        setupPlayerForCurrentTrack(autoPlay: true)
    }

    private func setupPlayerForCurrentTrack(autoPlay: Bool = false) {
        if let timeObserver {
            player?.removeTimeObserver(timeObserver)
            self.timeObserver = nil
        }

        player?.pause()
        player = nil

        progress = 0.0
        currentTimeText = "0:00"
        durationText = "0:00"
        isPlaying = false

        guard let previewUrl = currentTrack.previewUrl,
              let url = URL(string: previewUrl) else {
            return
        }

        let item = AVPlayerItem(url: url)
        let newPlayer = AVPlayer(playerItem: item)
        player = newPlayer

        addTimeObserver()

        if autoPlay {
            newPlayer.play()
            isPlaying = true
        }
    }

    private func addTimeObserver() {
        guard let player else { return }

        let interval = CMTime(seconds: 0.5, preferredTimescale: CMTimeScale(NSEC_PER_SEC))

        timeObserver = player.addPeriodicTimeObserver(forInterval: interval, queue: .main) { [weak self] currentTime in
            guard let self else { return }

            let currentSeconds = CMTimeGetSeconds(currentTime)
            let durationSeconds = CMTimeGetSeconds(player.currentItem?.duration ?? .zero)

            if durationSeconds.isFinite && durationSeconds > 0 {
                self.progress = currentSeconds / durationSeconds
                self.currentTimeText = Self.formatTime(currentSeconds)
                self.durationText = Self.formatTime(durationSeconds)
            } else {
                self.progress = 0.0
                self.currentTimeText = "0:00"
                self.durationText = self.currentTrack.durationText
            }
        }
    }

    private static func formatTime(_ seconds: Double) -> String {
        guard seconds.isFinite && !seconds.isNaN else { return "0:00" }
        let totalSeconds = Int(seconds)
        let minutes = totalSeconds / 60
        let remainingSeconds = totalSeconds % 60
        return String(format: "%d:%02d", minutes, remainingSeconds)
    }
}
