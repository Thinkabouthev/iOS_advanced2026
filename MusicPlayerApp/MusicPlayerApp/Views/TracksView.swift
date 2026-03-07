import SwiftUI

struct TracksView: View {

    @StateObject var viewModel: TracksViewModel
    let onTrackTap: ([Track], Int) -> Void

    var body: some View {
        Group {
            if viewModel.isLoading {
                ProgressView("Loading tracks...")
            } else if let errorMessage = viewModel.errorMessage {
                VStack(spacing: 12) {
                    Text("Error")
                        .font(.title2)
                        .bold()

                    Text(errorMessage)
                        .multilineTextAlignment(.center)
                        .foregroundStyle(.secondary)

                    Button("Try Again") {
                        Task {
                            await viewModel.loadTracks()
                        }
                    }
                    .buttonStyle(.borderedProminent)
                }
                .padding()
            } else {
                List {
                    albumHeader

                    Section("Tracks") {
                        ForEach(Array(viewModel.tracks.enumerated()), id: \.element.id) { index, track in
                            Button {
                                onTrackTap(viewModel.tracks, index)
                            } label: {
                                TrackRowView(track: track)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }
                .listStyle(.insetGrouped)
            }
        }
        .navigationTitle("Tracks")
        .task {
            if viewModel.tracks.isEmpty {
                await viewModel.loadTracks()
            }
        }
    }

    private var albumHeader: some View {
        VStack(spacing: 12) {
            AsyncImage(url: URL(string: viewModel.album.artworkUrl600)) { image in
                image
                    .resizable()
                    .scaledToFill()
            } placeholder: {
                RoundedRectangle(cornerRadius: 18)
                    .fill(Color.gray.opacity(0.2))
                    .overlay {
                        Image(systemName: "music.note.house")
                            .font(.largeTitle)
                            .foregroundStyle(.gray)
                    }
            }
            .frame(width: 220, height: 220)
            .clipShape(RoundedRectangle(cornerRadius: 18))

            Text(viewModel.album.collectionName)
                .font(.title2)
                .bold()
                .multilineTextAlignment(.center)

            Text(viewModel.album.artistName)
                .font(.headline)
                .foregroundStyle(.secondary)

            Text("\(viewModel.album.yearText) • \(viewModel.album.trackCount ?? 0) tracks")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 8)
        .listRowBackground(Color.clear)
    }
}

private struct TrackRowView: View {
    let track: Track

    var body: some View {
        HStack(spacing: 12) {
            Text("\(track.trackNumber ?? 0)")
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .frame(width: 28)

            AsyncImage(url: URL(string: track.artworkUrl100 ?? "")) { image in
                image
                    .resizable()
                    .scaledToFill()
            } placeholder: {
                RoundedRectangle(cornerRadius: 8)
                    .fill(Color.gray.opacity(0.2))
            }
            .frame(width: 50, height: 50)
            .clipShape(RoundedRectangle(cornerRadius: 8))

            VStack(alignment: .leading, spacing: 4) {
                Text(track.trackName)
                    .font(.headline)
                    .foregroundStyle(.primary)
                    .lineLimit(1)

                Text(track.artistName)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            Text(track.durationText)
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .padding(.vertical, 4)
    }
}
