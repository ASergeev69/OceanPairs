import UIKit

final class TileCell: UICollectionViewCell {

    static let reuseID = "TileCell"
    private let label = UILabel()

    override init(frame: CGRect) {
        super.init(frame: frame)
        label.textAlignment = .center
        label.adjustsFontSizeToFitWidth = true
        label.minimumScaleFactor = 0.4
        label.translatesAutoresizingMaskIntoConstraints = false
        contentView.addSubview(label)
        NSLayoutConstraint.activate([
            label.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 6),
            label.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -6),
            label.centerYAnchor.constraint(equalTo: contentView.centerYAnchor)
        ])
        contentView.layer.masksToBounds = true
        layer.shadowColor = OceanColors.deep.cgColor
        layer.shadowOpacity = 0.25
        layer.shadowRadius = 6
        layer.shadowOffset = CGSize(width: 0, height: 3)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) не используется")
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        // круглые карты
        contentView.layer.cornerRadius = min(bounds.width, bounds.height) / 2
    }

    func configure(with tile: MemoryGame.Tile) {
        let isNumber = tile.face.first?.isNumber ?? false
        if tile.isOpen || tile.isFound {
            label.text = tile.face
            label.font = isNumber ? .systemFont(ofSize: 24, weight: .heavy) : .systemFont(ofSize: 40)
            contentView.backgroundColor = tile.isFound ? OceanColors.found : .white
            contentView.alpha = tile.isFound ? 0.6 : 1
        } else {
            label.text = "🫧"
            label.font = .systemFont(ofSize: 22)
            contentView.backgroundColor = OceanColors.wave
            contentView.alpha = 1
        }
        label.textColor = OceanColors.deep
    }
}
