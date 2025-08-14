import Foundation

class PokemonListViewModel {

    private let repository: PokemonRepository
    private var pokemons: [PokemonListItem] = []
    private var nextUrl: String? = nil
    private var isLoadingMore = false
    private let limit = 20

    var onDataUpdated: (() -> Void)?
    var onError: ((String) -> Void)?

    init(repository: PokemonRepository = PokemonRepositoryImpl()) {
        self.repository = repository
    }

    func numberOfRows() -> Int { pokemons.count }

    func pokemon(at index: Int) -> PokemonListItem { pokemons[index] }

    func fetchPokemonList() {
        repository.fetchPokemonList(offset: 0, limit: limit) { [weak self] result in
            DispatchQueue.main.async {
                switch result {
                case .success(let (items, next)):
                    self?.pokemons = items
                    self?.nextUrl = next
                    self?.fetchDetailsForList(items: items)
                case .failure(let error):
                    self?.onError?(error.localizedDescription)
                }
            }
        }
    }

    func fetchMorePokemons() {
        guard let next = nextUrl, !isLoadingMore else { return }
        isLoadingMore = true
        let urlComponents = URLComponents(string: next)
        let offset = Int(urlComponents?.queryItems?.first(where: { $0.name == "offset" })?.value ?? "0") ?? 0
        repository.fetchPokemonList(offset: offset, limit: limit) { [weak self] result in
            DispatchQueue.main.async {
                self?.isLoadingMore = false
                switch result {
                case .success(let (items, next)):
                    self?.pokemons.append(contentsOf: items)
                    self?.nextUrl = next
                    self?.fetchDetailsForList(items: items)
                case .failure(let error):
                    self?.onError?(error.localizedDescription)
                }
            }
        }
    }

    private func fetchDetailsForList(items: [PokemonListItem]) {
        let startIndex = pokemons.count - items.count

        for (index, item) in items.enumerated() {
            repository.fetchPokemonDetail(url: item.url) { [weak self] result in
                DispatchQueue.main.async {
                    guard let self = self else { return }

                    let realIndex = startIndex + index
                    switch result {
                    case .success(let detail):
                        guard self.pokemons.indices.contains(realIndex) else { return }

                        self.pokemons[realIndex].abilities = detail.abilities.map { $0.ability.name }
                        self.pokemons[realIndex].types = detail.types.map { $0.type.name }
                        self.onDataUpdated?()
                    case .failure(let error):
                        print("Erro ao carregar detalhe: \(error)")
                    }
                }
            }
        }
    }
}
