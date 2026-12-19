import UIKit

// Оформление этого варианта игры: цвета, размеры, раскладка, подписи.
enum Palette {
    static let interfaceStyle: UIUserInterfaceStyle = .light
    static let gameTitle = "🌊 Морские пары"

    static let background = UIColor(red: 0.902, green: 0.969, blue: 0.984, alpha: 1.0)
    static let accent = UIColor(red: 0.000, green: 0.427, blue: 0.478, alpha: 1.0)

    static let cardBack = UIColor(red: 0.000, green: 0.588, blue: 0.651, alpha: 1.0)
    static let cardBackText = UIColor.white
    static let cardBackSymbol = "🫧"
    static let cardFace = UIColor.white
    static let cardFaceText = UIColor(red: 0.043, green: 0.145, blue: 0.271, alpha: 1.0)
    static let cardMatched = UIColor(red: 0.000, green: 0.588, blue: 0.651, alpha: 0.15)
    static let cardBorder = UIColor.clear
    static let cardBorderWidth: CGFloat = 0.0
    static let cardCornerRadius: CGFloat = 22
    static let cardFontSize: CGFloat = 34

    static let columns = 3
    static let gap: CGFloat = 12
    static let cardsTop: CGFloat = 120
    static let cardsBottomInset: CGFloat = 70
    static let controlsAtBottom = false

    static let buttonText = UIColor.white
    static let buttonBackground = UIColor(red: 0.000, green: 0.427, blue: 0.478, alpha: 1.0)
    static let buttonCornerRadius: CGFloat = 20
    static let buttonFont: UIFont = .systemFont(ofSize: 16, weight: .semibold)
    static let labelFont: UIFont = .systemFont(ofSize: 20, weight: .heavy)

    static let levels = [6, 9, 12]

    static let movesTitle = "Ходов"
    static let pointsTitle = "Баллы"
    static let restartTitle = "Сначала"
    static let mixTitle = "Тасовать"
    static let hintTitle = "Помощь (-2)"
    static let playTitle = "Нырнуть"
}
