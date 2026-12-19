import Foundation

enum GameTheme: String, CaseIterable {
    case sea = "Море"
    case transport = "Транспорт"
    case numbers = "Сумма 12"

    // В теме с числами парой считаются две карты с такой суммой
    static let targetSum = 12

    var emojis: [String] {
        switch self {
        case .sea: return "🐳🐬🐙🦀🐠🐡🦈🐚🦑🦞🐢🪼".map { String($0) }
        case .transport: return "🚗🚕🚌🚑🚒🚜🚲🛴✈️🚂⛵️🚁".map { String($0) }
        case .numbers: return []
        }
    }
}
