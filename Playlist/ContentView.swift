import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = PlaylistViewModel()

    var body: some View {
        GeometryReader { geometry in
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 20) {
                    PlaylistTopBar()

                    PlaylistCoverView(
                        coverURL: viewModel.playlist.coverURL,
                        side: geometry.size.width * 0.68
                    )
                    .frame(maxWidth: .infinity, alignment: .center)

                    PlaylistActionsRow(
                        downloads: viewModel.playlist.downloads,
                        listeners: viewModel.playlist.listeners
                    )

                    PlaylistHeader(
                        title: viewModel.playlist.title,
                        description: viewModel.playlist.description,
                        curator: viewModel.playlist.curatorName,
                        isVerified: viewModel.playlist.isVerified
                    )

                    TracksSection(tracks: viewModel.tracks)
                }
                .padding(.horizontal, 24)
                .padding(.vertical, 28)
                .frame(minHeight: geometry.size.height, alignment: .top)
            }
            .background(Color(uiColor: .systemGray6))
            .ignoresSafeArea(edges: .bottom)
        }
    }
}

#Preview {
    ContentView()
}

struct PlaylistTopBar: View {
    var body: some View {
        HStack {
            Button {} label: {
                Image(systemName: "chevron.backward")
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundStyle(.primary)
            }

            Spacer()

            Button {} label: {
                Image(systemName: "ellipsis.circle")
                    .font(.system(size: 22, weight: .medium))
                    .foregroundStyle(.primary)
            }
        }
    }
}

struct PlaylistCoverView: View {
    let coverURL: URL?
    let side: CGFloat

    var body: some View {
        AsyncImage(url: coverURL) { phase in
            switch phase {
            case .success(let image):
                image
                    .resizable()
                    .scaledToFill()
            default:
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .fill(.gray.opacity(0.2))
                    .overlay(
                        Image(systemName: "music.note.list")
                            .font(.system(size: 36, weight: .semibold))
                            .foregroundStyle(.gray)
                    )
            }
        }
        .frame(width: side, height: side)
        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
        .shadow(color: .black.opacity(0.12), radius: 12, x: 0, y: 6)
    }
}

struct PlaylistActionsRow: View {
    let downloads: Int
    let listeners: Int

    var body: some View {
        HStack(spacing: 18) {
            StatBadge(
                systemImage: "arrow.down.circle",
                value: downloads
            )

            StatBadge(
                systemImage: "person.2.fill",
                value: listeners
            )

            Spacer()

            Button {} label: {
                ZStack {
                    Circle()
                        .fill(Color.orange)
                        .frame(width: 54, height: 54)

                    Image(systemName: "play.fill")
                        .font(.system(size: 20, weight: .bold))
                        .foregroundStyle(.white)
                        .offset(x: 2)
                }
                .shadow(color: .orange.opacity(0.35), radius: 10, x: 0, y: 6)
            }
        }
    }
}

struct StatBadge: View {
    let systemImage: String
    let value: Int

    var body: some View {
        HStack(spacing: 6) {
            Image(systemName: systemImage)
                .font(.system(size: 16, weight: .semibold))
                .foregroundStyle(.primary)
            Text("\(value)")
                .font(.subheadline)
                .foregroundStyle(.primary)
        }
        .padding(.horizontal, 10)
        .padding(.vertical, 8)
        .background(
            RoundedRectangle(cornerRadius: 12, style: .continuous)
                .fill(Color.white)
                .shadow(color: .black.opacity(0.05), radius: 4, x: 0, y: 2)
        )
    }
}

struct PlaylistHeader: View {
    let title: String
    let description: String
    let curator: String
    let isVerified: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(title)
                .font(.system(size: 26, weight: .bold))
                .foregroundStyle(.primary)

            Text(description)
                .font(.body)
                .foregroundStyle(.secondary)
                .fixedSize(horizontal: false, vertical: true)

            HStack(spacing: 10) {
                Circle()
                    .fill(Color.black.opacity(0.12))
                    .frame(width: 32, height: 32)
                    .overlay(
                        Image(systemName: "person.crop.circle.fill")
                            .foregroundStyle(.primary)
                    )

                Text(curator)
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(.primary)

                if isVerified {
                    Image(systemName: "checkmark.seal.fill")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundStyle(.blue)
                }
            }
        }
    }
}

struct TracksSection: View {
    let tracks: [Track]

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            ForEach(tracks) { track in
                TrackRow(track: track)
            }
        }
    }
}

struct TrackRow: View {
    let track: Track

    var body: some View {
        HStack(spacing: 14) {
            AsyncImage(url: track.artworkURL) { phase in
                switch phase {
                case .success(let image):
                    image
                        .resizable()
                        .scaledToFill()
                default:
                    RoundedRectangle(cornerRadius: 8, style: .continuous)
                        .fill(.gray.opacity(0.15))
                        .overlay(
                            Image(systemName: "music.note")
                                .foregroundStyle(.gray)
                        )
                }
            }
            .frame(width: 60, height: 60)
            .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))

            VStack(alignment: .leading, spacing: 6) {
                Text(track.title)
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundStyle(.primary)

                HStack(spacing: 6) {
                    if track.isExplicit {
                        Text("E")
                            .font(.system(size: 12, weight: .heavy))
                            .foregroundStyle(.white)
                            .frame(width: 16, height: 16)
                            .background(Color.black)
                            .clipShape(RoundedRectangle(cornerRadius: 3, style: .continuous))
                    }

                    Text(track.artist)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .lineLimit(1)
                }
            }

            Spacer()

            Button {} label: {
                Image(systemName: "ellipsis")
                    .rotationEffect(.degrees(90))
                    .font(.system(size: 18, weight: .bold))
                    .foregroundStyle(.primary)
            }
            .padding(.leading, 4)
        }
        .padding(.horizontal, 4)
    }
}
