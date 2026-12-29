import Foundation

enum Greeting {
    // Якщо ім’я не передано або воно порожнє, пропускаємо звертання.
    static func text(for name: String?) -> String {
        let value = name?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        return value.isEmpty ? "Привіт!" : "Привіт, \(value)!"
    }
}
