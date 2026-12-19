# OceanPairs

Игра на поиск пар карточек (Concentration) для iOS, Swift + UIKit, паттерн MVC.

Светлая морская тема. Стартовое меню на UITableViewController (выбор колоды и сложности), экран игры в UINavigationController на UICollectionView с круглыми картами, прогресс-бар, подсказка «покачиванием» карт. Модель сообщает контроллеру о событиях через протокол-делегат MemoryGameDelegate. Колода «Примеры»: пара — пример и ответ.

## Как запустить

1. Скачать: Code → Download ZIP, распаковать.
2. Открыть `OceanPairs.xcodeproj` в Xcode 14 или новее.
3. Выбрать симулятор iPhone (или My Mac (Designed for iPad)) и нажать ▶.

Для запуска на своём iPhone: Signing & Capabilities → Team → свой Apple ID, и поменять Bundle Identifier на уникальный.
