import UIKit

// Стартовый экран: таблица с выбором колоды и сложности.
final class MenuViewController: UITableViewController {

    private var deck: Deck = .sea
    private var difficulty: Difficulty = .easy

    init() {
        super.init(style: .insetGrouped)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) не используется")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Морские пары"
        tableView.backgroundColor = OceanColors.background
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
        tableView.tableFooterView = makePlayFooter()
    }

    private func makePlayFooter() -> UIView {
        let footer = UIView(frame: CGRect(x: 0, y: 0, width: view.bounds.width, height: 110))
        var config = UIButton.Configuration.filled()
        config.title = "Нырнуть"
        config.image = UIImage(systemName: "water.waves")
        config.imagePadding = 8
        config.cornerStyle = .capsule
        config.baseBackgroundColor = OceanColors.deep
        config.baseForegroundColor = .white
        let button = UIButton(configuration: config)
        button.addTarget(self, action: #selector(startGame), for: .touchUpInside)
        button.translatesAutoresizingMaskIntoConstraints = false
        footer.addSubview(button)
        NSLayoutConstraint.activate([
            button.centerXAnchor.constraint(equalTo: footer.centerXAnchor),
            button.centerYAnchor.constraint(equalTo: footer.centerYAnchor),
            button.widthAnchor.constraint(equalToConstant: 220),
            button.heightAnchor.constraint(equalToConstant: 54)
        ])
        return footer
    }

    // MARK: - Data Source

    override func numberOfSections(in tableView: UITableView) -> Int {
        return 2
    }

    override func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? {
        return section == 0 ? "Колода" : "Глубина погружения"
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return section == 0 ? Deck.allCases.count : Difficulty.allCases.count
    }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
        var content = cell.defaultContentConfiguration()
        if indexPath.section == 0 {
            let item = Deck.allCases[indexPath.row]
            content.text = item.title
            content.secondaryText = item.preview
            cell.accessoryType = item == deck ? .checkmark : .none
        } else {
            let item = Difficulty.allCases[indexPath.row]
            content.text = item.title
            cell.accessoryType = item == difficulty ? .checkmark : .none
        }
        cell.contentConfiguration = content
        cell.tintColor = OceanColors.deep
        return cell
    }

    // MARK: - Delegate

    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if indexPath.section == 0 {
            deck = Deck.allCases[indexPath.row]
        } else {
            difficulty = Difficulty.allCases[indexPath.row]
        }
        tableView.reloadSections(IndexSet(integer: indexPath.section), with: .automatic)
    }

    @objc private func startGame() {
        let game = GameViewController(deck: deck, difficulty: difficulty)
        navigationController?.pushViewController(game, animated: true)
    }
}
