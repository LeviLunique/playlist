import Foundation

@MainActor
final class PlaylistViewModel: ObservableObject {
    @Published var playlist: PlaylistDetails
    @Published var tracks: [Track]

    init() {
        playlist = PlaylistDetails(
            title: "Playlist Maneira",
            description: "Essa playlist é destinada aos melhores Jr. Learners do Planeta ADDA",
            curatorName: "Playlist de Yosda",
            curatorSubtitle: "",
            coverURL: URL(string: "https://upload.wikimedia.org/wikipedia/commons/2/26/Abraham_Mignon_-_Flowers_in_a_metal_vase.jpg"),
            listeners: 8,
            downloads: 0,
            isVerified: true
        )

        tracks = [
            Track(
                title: "Dog Days Are Over",
                artist: "Florence + The Machine",
                artworkURL: URL(string: "https://dn710604.ca.archive.org/0/items/mbid-48d88fef-45dc-402b-b020-5ddffdad0cc7/mbid-48d88fef-45dc-402b-b020-5ddffdad0cc7-6618380575_thumb500.jpg"),
                isExplicit: false
            ),
            Track(
                title: "Glasshouses",
                artist: "Maribou State",
                artworkURL: URL(string: "https://ia902806.us.archive.org/0/items/mbid-0ea83e99-3344-4a9f-901a-e4801a72d9dd/mbid-0ea83e99-3344-4a9f-901a-e4801a72d9dd-21019748512_thumb500.jpg"),
                isExplicit: true
            ),
            Track(
                title: "Against The Grain",
                artist: "City and Colour",
                artworkURL: URL(string: "https://dn710207.ca.archive.org/0/items/mbid-685c0466-56ab-4b2e-a1b3-4aa903485338/mbid-685c0466-56ab-4b2e-a1b3-4aa903485338-26393783090_thumb500.jpg"),
                isExplicit: false
            ),
            Track(
                title: "Homemade Dynamite",
                artist: "Lorde",
                artworkURL: URL(string: "https://ia801403.us.archive.org/23/items/mbid-0024c5d8-8b54-459f-ab43-afeab54030a8/mbid-0024c5d8-8b54-459f-ab43-afeab54030a8-17054895075_thumb500.jpg"),
                isExplicit: true
            ),
            Track(
                title: "Let Go",
                artist: "LAUREL",
                artworkURL: URL(string: "https://dn721803.ca.archive.org/0/items/mbid-065814a7-6b97-47f2-9094-94c95ec8ccf1/mbid-065814a7-6b97-47f2-9094-94c95ec8ccf1-29718598115_thumb500.jpg"),
                isExplicit: false
            ),
            Track(
                title: "Smile",
                artist: "Wolf Alice",
                artworkURL: URL(string: "https://dn721808.ca.archive.org/0/items/mbid-0f1216f6-12ab-4f94-a080-a178bc44add2/mbid-0f1216f6-12ab-4f94-a080-a178bc44add2-33505390595_thumb500.jpg"),
                isExplicit: false
            ),
            Track(
                title: "The Kids From...",
                artist: "My Chemical Romance",
                artworkURL: URL(string: "https://ia904509.us.archive.org/32/items/mbid-e94fd4fd-8790-32e1-926f-752de1b0027b/mbid-e94fd4fd-8790-32e1-926f-752de1b0027b-7852300973_thumb500.jpg"),
                isExplicit: false
            )
        ]
    }
}
