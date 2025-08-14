import UIKit

class PokemonCell: UITableViewCell {
    static let identifier = "PokemonCell"

    private let nameLabel = UILabel()
    private let abilitiesLabel = UILabel()
    private let typesLabel = UILabel()
    private let pokemonImageView = UIImageView()

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)

        nameLabel.font = UIFont.boldSystemFont(ofSize: 18)
        typesLabel.font = UIFont.systemFont(ofSize: 14)
        abilitiesLabel.font = UIFont.systemFont(ofSize: 14)
        typesLabel.textColor = .secondaryLabel
        abilitiesLabel.textColor = .secondaryLabel
        pokemonImageView.contentMode = .scaleAspectFit

        let stack = UIStackView(arrangedSubviews: [nameLabel, typesLabel, abilitiesLabel])
        stack.axis = .vertical
        stack.spacing = 4

        contentView.addSubview(pokemonImageView)
        contentView.addSubview(stack)

        pokemonImageView.translatesAutoresizingMaskIntoConstraints = false
        stack.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            pokemonImageView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            pokemonImageView.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
            pokemonImageView.widthAnchor.constraint(equalToConstant: 50),
            pokemonImageView.heightAnchor.constraint(equalToConstant: 50),

            stack.leadingAnchor.constraint(equalTo: pokemonImageView.trailingAnchor, constant: 16),
            stack.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            stack.centerYAnchor.constraint(equalTo: contentView.centerYAnchor)
        ])
    }

    required init?(coder: NSCoder) { fatalError() }

    func configure(with pokemon: PokemonListItem) {
        nameLabel.text = pokemon.name.capitalized
        typesLabel.text = "Types: \(pokemon.types?.joined(separator: ", ") ?? "-")"
        abilitiesLabel.text = "Abilities: \(pokemon.abilities?.joined(separator: ", ") ?? "-")"

        pokemonImageView.image = nil

        if let url = URL(string: pokemon.imageUrl) {
            DispatchQueue.global().async {
                if let data = try? Data(contentsOf: url),
                   let image = UIImage(data: data) {
                    DispatchQueue.main.async {
                        self.pokemonImageView.image = image
                    }
                }
            }
        }
    }
}
