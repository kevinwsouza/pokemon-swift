import UIKit

class PokemonListViewController: UIViewController, UITableViewDataSource, UITableViewDelegate {

    private let pokemonView = PokemonListView()
    private let viewModel = PokemonListViewModel()

    override func loadView() { view = pokemonView }

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Pokémons"
        pokemonView.tableView.dataSource = self
        pokemonView.tableView.delegate = self

        viewModel.onDataUpdated = { [weak self] in
            self?.pokemonView.tableView.reloadData()
        }
        viewModel.onError = { error in
            print("Erro: \(error)")
        }
        viewModel.fetchPokemonList()
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        viewModel.numberOfRows()
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {

        if indexPath.row == viewModel.numberOfRows() - 1 {
            viewModel.fetchMorePokemons() // Paginação infinita
        }

        guard let cell = tableView.dequeueReusableCell(withIdentifier: PokemonCell.identifier, for: indexPath) as? PokemonCell else {
            return UITableViewCell()
        }
        let pokemon = viewModel.pokemon(at: indexPath.row)
        cell.configure(with: pokemon)
        return cell
    }
}
