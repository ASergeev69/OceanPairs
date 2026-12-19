import Foundation

// Набор карт. Каждая пара — две строки: в морской колоде они одинаковые,
// в «Примерах» на одной карте пример, на другой ответ.
enum Deck: Int, CaseIterable {
    case sea
    case transport
    case math

    var title: String {
        switch self {
        case .sea: return "Морские жители"
        case .transport: return "Транспорт"
        case .math: return "Примеры"
        }
    }

    var preview: String {
        switch self {
        case .sea: return "🐳 🐙 🐠 🦀"
        case .transport: return "🚗 ✈️ ⛵️ 🚂"
        case .math: return "пара: «3+4» и «7»"
        }
    }

    func makePairs(count: Int) -> [(String, String)] {
        switch self {
        case .sea:
            return Deck.emojiPairs("🐳🐬🐙🦀🐠🐡🦈🐚🦑🦞🐢🪼🦭🐋🪸", count: count)
        case .transport:
            return Deck.emojiPairs("🚗🚕🚌🚑🚒🚜🚲🛴✈️🚂⛵️🚁🛵🚀🚤", count: count)
        case .math:
            // ответы не повторяются, иначе пару нельзя было бы определить однозначно
            var usedAnswers = Set<Int>()
            var pairs: [(String, String)] = []
            while pairs.count < count {
                let a = Int.random(in: 1...9)
                let b = Int.random(in: 1...9)
                guard !usedAnswers.contains(a + b) else { continue }
                usedAnswers.insert(a + b)
                pairs.append(("\(a)+\(b)", "\(a + b)"))
            }
            return pairs
        }
    }

    private static func emojiPairs(_ symbols: String, count: Int) -> [(String, String)] {
        let shuffled = symbols.map { String($0) }.shuffled()
        return shuffled.prefix(count).map { ($0, $0) }
    }
}

enum Difficulty: Int, CaseIterable {
    case easy
    case medium
    case hard

    var title: String {
        switch self {
        case .easy: return "Мелководье · 6 пар"
        case .medium: return "Открытое море · 8 пар"
        case .hard: return "Глубина · 12 пар"
        }
    }

    var pairs: Int {
        switch self {
        case .easy: return 6
        case .medium: return 8
        case .hard: return 12
        }
    }

    var columns: Int {
        return self == .easy ? 3 : 4
    }
}
