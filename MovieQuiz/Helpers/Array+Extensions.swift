import Foundation

extension Array {
    subscript(safe index: Int) -> Element? {
        get {
            // Проверяем, входит ли индекс в допустимый диапазон массива
            if indices.contains(index) {
                return self[index] // Возвращаем элемент по индексу
            } else {
                return nil // Если индекс за пределами массива — возвращаем nil
            }
        }
    }
}
