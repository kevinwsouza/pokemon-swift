import Foundation

protocol PokemonRepository {
    func fetchPokemonList(offset: Int, limit: Int, completion: @escaping (Result<([PokemonListItem], String?), Error>) -> Void)
    func fetchPokemonDetail(url: String, completion: @escaping (Result<PokemonDetail, Error>) -> Void)
}

final class PokemonRepositoryImpl: PokemonRepository {

    func fetchPokemonList(offset: Int, limit: Int, completion: @escaping (Result<([PokemonListItem], String?), Error>) -> Void) {
        let urlString = "https://pokeapi.co/api/v2/pokemon?offset=\(offset)&limit=\(limit)"
        guard let url = URL(string: urlString) else { return completion(.failure(NSError(domain: "Invalid URL", code: 0))) }

        URLSession.shared.dataTask(with: url) { data, _, error in
            if let error = error { return completion(.failure(error)) }
            guard let data = data,
                  let json = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
                  let results = json["results"] as? [[String: String]] else {
                return completion(.failure(NSError(domain: "Invalid Data", code: 0)))
            }

            let pokemons = results.map { PokemonListItem(name: $0["name"] ?? "", url: $0["url"] ?? "") }
            let nextUrl = json["next"] as? String
            completion(.success((pokemons, nextUrl)))
        }.resume()
    }

    func fetchPokemonDetail(url: String, completion: @escaping (Result<PokemonDetail, Error>) -> Void) {
        guard let url = URL(string: url) else { return completion(.failure(NSError(domain: "Invalid URL", code: 0))) }
        URLSession.shared.dataTask(with: url) { data, _, error in
            if let error = error { return completion(.failure(error)) }
            guard let data = data,
                  let detail = try? JSONDecoder().decode(PokemonDetail.self, from: data) else {
                return completion(.failure(NSError(domain: "Decoding Error", code: 0)))
            }
            completion(.success(detail))
        }.resume()
    }
}
