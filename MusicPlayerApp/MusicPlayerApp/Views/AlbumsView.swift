import SwiftUI
import Combine

struct AlbumsView: View {

    @StateObject var viewModel: AlbumsViewModel
    let onAlbumTap: (Album) -> Void

    var body: some View {
        VStack(spacing: 12) {
            searchSection

            contentSection
        }
        .padding(.top, 8)
        .navigationTitle("Albums")
        .task {
            if viewModel.albums.isEmpty {
                await viewModel.loadAlbums()
            }
        }
    }

    private var searchSection: some View {
        HStack(spacing: 10) {
            TextField("Search artist or album", text: $viewModel.searchText)
                .textFieldStyle(.roundedBorder)

            Button("Search") {
                Task {
                    await viewModel.searchAlbums()
                }
            }
            .buttonStyle(.borderedProminent)
        }
        .padding(.horizontal)
    }

    @ViewBuilder
    private var contentSection: some View {
        if viewModel.isLoading {
            Spacer()
            ProgressView("Loading albums...")
            Spacer()
        } else if let errorMessage = viewModel.errorMessage {
            Spacer()
            VStack(spacing: 12) {
                Text("Error")
                    .font(.title2)
                    .bold()

                Text(errorMessage)
                    .multilineTextAlignment(.center)
                    .foregroundStyle(.secondary)

                Button("Try Again") {
                    Task {
                        await viewModel.searchAlbums()
                    }
                }
                .buttonStyle(.borderedProminent)
            }
            .padding()
            Spacer()
        } else {
            List(viewModel.albums, id: \.id) { album in
                Button {
                    onAlbumTap(album)
                } label: {
                    AlbumRowView(album: album)
                }
                .buttonStyle(.plain)
            }
            .listStyle(.plain)
        }
    }
}

private struct AlbumRowView: View {
    let album: Album

    var body: some View {
        HStack(spacing: 12) {
            AsyncImage(url: URL(string: album.artworkUrl100 ?? "")) { image in
                image
                    .resizable()
                    .scaledToFill()
            } placeholder: {
                ZStack {
                    RoundedRectangle(cornerRadius: 10)
                        .fill(Color.gray.opacity(0.2))
                    Image(systemName: "music.note.list")
                        .font(.title2)
                        .foregroundStyle(.gray)
                }
            }
            .frame(width: 70, height: 70)
            .clipShape(RoundedRectangle(cornerRadius: 10))

            VStack(alignment: .leading, spacing: 6) {
                Text(album.collectionName)
                    .font(.headline)
                    .foregroundStyle(.primary)
                    .lineLimit(2)

                Text(album.artistName)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                Text("\(album.trackCount ?? 0) tracks")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Spacer()
        }
        .padding(.vertical, 4)
    }
}
