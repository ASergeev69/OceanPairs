import Foundation

// Делегат модели (лекция 5): модель сообщает контроллеру о событиях,
// не зная, какой именно это класс.
protocol MemoryGameDelegate: AnyObject {
    func memoryGame(_ game: MemoryGame, didMatchTilesAt indices: [Int])
    func memoryGame(_ game: MemoryGame, didMissTilesAt indices: [Int])
    func memoryGameDidFinish(_ game: MemoryGame)
}

final class MemoryGame {

    struct Tile {
        let pairID: Int
        let face: String
        var isOpen = false
        var isFound = false
    }

    weak var delegate: MemoryGameDelegate?

    private(set) var tiles: [Tile] = []
    private(set) var points = 0
    private(set) var turns = 0
    private(set) var hintsLeft = 3

    private var openIndices: [Int] {
        return tiles.indices.filter { tiles[$0].isOpen && !tiles[$0].isFound }
    }

    var isBusy: Bool { return openIndices.count >= 2 }
    var totalPairs: Int { return tiles.count / 2 }
    var foundPairs: Int { return tiles.filter { $0.isFound }.count / 2 }

    init(deck: Deck, pairs: Int) {
        for (pairID, faces) in deck.makePairs(count: pairs).enumerated() {
            tiles.append(Tile(pairID: pairID, face: faces.0))
            tiles.append(Tile(pairID: pairID, face: faces.1))
        }
        tiles.shuffle()
    }

    func open(at index: Int) {
        guard tiles.indices.contains(index),
              !tiles[index].isOpen, !tiles[index].isFound, !isBusy else { return }
        tiles[index].isOpen = true

        let open = openIndices
        guard open.count == 2 else { return }
        turns += 1
        if tiles[open[0]].pairID == tiles[open[1]].pairID {
            for i in open { tiles[i].isFound = true }
            points += 10
            delegate?.memoryGame(self, didMatchTilesAt: open)
            if foundPairs == totalPairs {
                delegate?.memoryGameDidFinish(self)
            }
        } else {
            points = max(0, points - 2)
            delegate?.memoryGame(self, didMissTilesAt: open)
        }
    }

    func closeMissed() {
        for i in openIndices { tiles[i].isOpen = false }
    }

    func hintPair() -> [Int]? {
        guard hintsLeft > 0 else { return nil }
        let hidden = tiles.indices.filter { !tiles[$0].isFound && !tiles[$0].isOpen }
        for i in hidden {
            if let j = hidden.first(where: { $0 != i && tiles[$0].pairID == tiles[i].pairID }) {
                hintsLeft -= 1
                points = max(0, points - 5)
                return [i, j]
            }
        }
        return nil
    }
}
