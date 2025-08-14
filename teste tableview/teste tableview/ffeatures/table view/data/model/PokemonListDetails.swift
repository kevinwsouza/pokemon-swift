import Foundation

struct PokemonDetail: Decodable {
    let abilities: [AbilityEntry]
    let types: [TypeEntry]

    struct AbilityEntry: Decodable {
        let ability: Ability
        struct Ability: Decodable {
            let name: String
        }
    }

    struct TypeEntry: Decodable {
        let type: Type
        struct `Type`: Decodable {
            let name: String
        }
    }
}
