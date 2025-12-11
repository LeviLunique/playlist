import Foundation

struct PlaylistDetails {
    let title: String
    let description: String
    let curatorName: String
    let curatorSubtitle: String
    let coverURL: URL?
    let listeners: Int
    let downloads: Int
    let isVerified: Bool
}

struct Track: Identifiable, Hashable {
    let id = UUID()
    let title: String
    let artist: String
    let artworkURL: URL?
    let isExplicit: Bool
}
