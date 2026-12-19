import UIKit

final class GameViewController: UIViewController,
                                UICollectionViewDataSource,
                                UICollectionViewDelegateFlowLayout,
                                MemoryGameDelegate {

    private let deck: Deck
    private let difficulty: Difficulty
    private var game: MemoryGame

    private var collectionView: UICollectionView!
    private let progressView = UIProgressView(progressViewStyle: .bar)
    private let statusLabel = UILabel()
    private var hintItem: UIBarButtonItem?

    init(deck: Deck, difficulty: Difficulty) {
        self.deck = deck
        self.difficulty = difficulty
        self.game = MemoryGame(deck: deck, pairs: difficulty.pairs)
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) не используется")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = OceanColors.background
        navigationItem.largeTitleDisplayMode = .never

        let hint = UIBarButtonItem(image: UIImage(systemName: "lightbulb.fill"), style: .plain,
                                   target: self, action: #selector(showHint))
        let restart = UIBarButtonItem(image: UIImage(systemName: "arrow.triangle.2.circlepath"), style: .plain,
                                      target: self, action: #selector(restart))
        navigationItem.rightBarButtonItems = [hint, restart]
        hintItem = hint

        game.delegate = self
        setupStatus()
        setupCollection()
        refreshStatus()
    }

    // MARK: - Интерфейс

    private func setupStatus() {
        progressView.progressTintColor = OceanColors.deep
        progressView.trackTintColor = OceanColors.wave.withAlphaComponent(0.2)
        progressView.layer.cornerRadius = 3
        progressView.clipsToBounds = true

        statusLabel.font = .systemFont(ofSize: 15, weight: .medium)
        statusLabel.textColor = OceanColors.deep
        statusLabel.textAlignment = .center

        let views: [UIView] = [progressView, statusLabel]
        for item in views {
            item.translatesAutoresizingMaskIntoConstraints = false
            view.addSubview(item)
        }
        let guide = view.safeAreaLayoutGuide
        NSLayoutConstraint.activate([
            progressView.topAnchor.constraint(equalTo: guide.topAnchor, constant: 8),
            progressView.leadingAnchor.constraint(equalTo: guide.leadingAnchor, constant: 20),
            progressView.trailingAnchor.constraint(equalTo: guide.trailingAnchor, constant: -20),
            progressView.heightAnchor.constraint(equalToConstant: 6),
            statusLabel.topAnchor.constraint(equalTo: progressView.bottomAnchor, constant: 8),
            statusLabel.centerXAnchor.constraint(equalTo: guide.centerXAnchor)
        ])
    }

    private func setupCollection() {
        let layout = UICollectionViewFlowLayout()
        layout.minimumInteritemSpacing = 14
        layout.minimumLineSpacing = 14
        layout.sectionInset = UIEdgeInsets(top: 10, left: 20, bottom: 20, right: 20)

        collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
        collectionView.backgroundColor = .clear
        collectionView.dataSource = self
        collectionView.delegate = self
        collectionView.register(TileCell.self, forCellWithReuseIdentifier: TileCell.reuseID)
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(collectionView)

        NSLayoutConstraint.activate([
            collectionView.topAnchor.constraint(equalTo: statusLabel.bottomAnchor, constant: 8),
            collectionView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            collectionView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            collectionView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }

    private func refreshStatus() {
        title = "Баллы: \(game.points)"
        statusLabel.text = "Найдено \(game.foundPairs) из \(game.totalPairs) · ходов \(game.turns) · подсказок \(game.hintsLeft)"
        progressView.setProgress(Float(game.foundPairs) / Float(max(1, game.totalPairs)), animated: true)
        hintItem?.isEnabled = game.hintsLeft > 0
    }

    private func flip(_ index: Int) {
        guard game.tiles.indices.contains(index),
              let cell = collectionView.cellForItem(at: IndexPath(item: index, section: 0)) as? TileCell else { return }
        let tile = game.tiles[index]
        UIView.transition(with: cell.contentView, duration: 0.3, options: .transitionFlipFromRight) {
            cell.configure(with: tile)
        }
    }

    // MARK: - UICollectionViewDataSource

    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return game.tiles.count
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: TileCell.reuseID, for: indexPath)
        (cell as? TileCell)?.configure(with: game.tiles[indexPath.item])
        return cell
    }

    // MARK: - UICollectionViewDelegateFlowLayout

    func collectionView(_ collectionView: UICollectionView,
                        layout collectionViewLayout: UICollectionViewLayout,
                        sizeForItemAt indexPath: IndexPath) -> CGSize {
        let columns = CGFloat(difficulty.columns)
        let available = collectionView.bounds.width - 40 - 14 * (columns - 1)
        let side = floor(available / columns)
        return CGSize(width: side, height: side)
    }

    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        game.open(at: indexPath.item)
        flip(indexPath.item)
        refreshStatus()
    }

    // MARK: - MemoryGameDelegate

    func memoryGame(_ game: MemoryGame, didMatchTilesAt indices: [Int]) {
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.35) { [weak self] in
            guard let self = self, self.game === game else { return }
            for index in indices {
                guard let cell = self.collectionView.cellForItem(at: IndexPath(item: index, section: 0)) else { continue }
                UIView.animate(withDuration: 0.15, animations: {
                    cell.transform = CGAffineTransform(scaleX: 1.2, y: 1.2)
                }, completion: { _ in
                    UIView.animate(withDuration: 0.2) { cell.transform = .identity }
                })
            }
        }
    }

    func memoryGame(_ game: MemoryGame, didMissTilesAt indices: [Int]) {
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) { [weak self] in
            guard let self = self, self.game === game else { return }
            self.game.closeMissed()
            indices.forEach { self.flip($0) }
            self.refreshStatus()
        }
    }

    func memoryGameDidFinish(_ game: MemoryGame) {
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) { [weak self] in
            guard let self = self else { return }
            let alert = UIAlertController(title: "Все пары найдены! 🐳",
                                          message: "Баллы: \(game.points)\nХодов: \(game.turns)",
                                          preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "Ещё раз", style: .default) { _ in
                self.restart()
            })
            alert.addAction(UIAlertAction(title: "В меню", style: .cancel) { _ in
                self.navigationController?.popViewController(animated: true)
            })
            self.present(alert, animated: true)
        }
    }

    // MARK: - Кнопки

    @objc private func restart() {
        game = MemoryGame(deck: deck, pairs: difficulty.pairs)
        game.delegate = self
        UIView.transition(with: collectionView, duration: 0.4, options: .transitionCrossDissolve) {
            self.collectionView.reloadData()
        }
        refreshStatus()
    }

    @objc private func showHint() {
        guard let pair = game.hintPair() else { return }
        refreshStatus()
        // подсказка: две парные карты «покачиваются»
        for index in pair {
            guard let cell = collectionView.cellForItem(at: IndexPath(item: index, section: 0)) else { continue }
            UIView.animate(withDuration: 0.12, delay: 0, options: [.autoreverse, .repeat, .allowUserInteraction], animations: {
                cell.transform = CGAffineTransform(rotationAngle: 0.15)
            })
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.4) {
                cell.layer.removeAllAnimations()
                cell.transform = .identity
            }
        }
    }
}
