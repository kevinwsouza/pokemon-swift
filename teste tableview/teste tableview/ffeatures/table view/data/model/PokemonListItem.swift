import Foundation

struct PokemonListItem {
    let name: String
    let url: String

    var id: String {
            let segments = URL(string: url)?.pathComponents ?? []
            return segments.last(where: { !$0.isEmpty && Int($0) != nil }) ?? ""
        }

    var imageUrl: String {
        return "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/\(id).png"
    }

    // Campos opcionais preenchidos após fetch de detalhe
    var types: [String]? = nil
    var abilities: [String]? = nil
}
