import SwiftUI

struct PlayerView: View {

    @StateObject var viewModel: PlayerViewModel

    var body: some View {
        VStack(spacing: 28) {
            Spacer()

            AsyncImage(url: URL(string: viewModel.currentTrack.artworkUrl600)) { image in
                image
                    .resizable()
                    .scaledToFill()
            } placeholder: {
                RoundedRectangle(cornerRadius: 24)
                    .fill(Color.gray.opacity(0.2))
                    .overlay {
                        Image(systemName: "music.note")
                            .font(.system(size: 60))
                            .foregroundStyle(.gray)
                    }
            }
            .frame(width: 300, height: 300)
            .clipShape(RoundedRectangle(cornerRadius: 24))

            VStack(spacing: 8) {
                Text(viewModel.currentTrack.trackName)
                    .font(.title2)
                    .bold()
                    .multilineTextAlignment(.center)

                Text(viewModel.currentTrack.artistName)
                    .font(.headline)
                    .foregroundStyle(.secondary)

                if let albumName = viewModel.currentTrack.collectionName {
                    Text(albumName)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
            }
            .padding(.horizontal)

            VStack(spacing: 8) {
                Slider(
                    value: Binding(
                        get: { viewModel.progress },
                        set: { newValue in
                            viewModel.seek(to: newValue)
                        }
                    ),
                    in: 0...1
                )
                .padding(.horizontal)

                HStack {
                    Text(viewModel.currentTimeText)
                        .font(.caption)
                        .foregroundStyle(.secondary)

                    Spacer()

                    Text(viewModel.durationText)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                .padding(.horizontal)
            }

            HStack(spacing: 40) {
                Button {
                    viewModel.playPreviousTrack()
                } label: {
                    Image(systemName: "backward.fill")
                        .font(.system(size: 24))
                }

                Button {
                    viewModel.togglePlayPause()
                } label: {
                    Image(systemName: viewModel.isPlaying ? "pause.circle.fill" : "play.circle.fill")
                        .font(.system(size: 70))
                }

                Button {
                    viewModel.playNextTrack()
                } label: {
                    Image(systemName: "forward.fill")
                        .font(.system(size: 24))
                }
            }
            .buttonStyle(.plain)

            Spacer()
        }
        .padding()
        .navigationTitle("Player")
        .navigationBarTitleDisplayMode(.inline)
    }
}
