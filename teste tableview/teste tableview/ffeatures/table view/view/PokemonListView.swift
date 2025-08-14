import UIKit

class PokemonListView: UIView {

    let tableView: UITableView = {
        let tv = UITableView()
        tv.register(PokemonCell.self, forCellReuseIdentifier: PokemonCell.identifier)
        tv.rowHeight = 80
        return tv
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        addSubview(tableView)
        tableView.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: topAnchor),
            tableView.bottomAnchor.constraint(equalTo: bottomAnchor),
            tableView.leadingAnchor.constraint(equalTo: leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: trailingAnchor)
        ])
    }

    required init?(coder: NSCoder) { fatalError() }
}
