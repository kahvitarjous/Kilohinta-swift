import Foundation

/// Kilohinta: compare grocery offers by price per kilo (EUR/kg).
/// Live calculator: https://kahvitarjous.com/kahvin-kilohinta/
public enum Kilohinta {
    public struct Offer: Equatable {
        public let name: String
        public let price: Double
        public let grams: Double
        public init(name: String, price: Double, grams: Double) {
            self.name = name
            self.price = price
            self.grams = grams
        }
        public var pricePerKilo: Double? {
            Kilohinta.pricePerKilo(price: price, grams: grams)
        }
    }

    public static func parsePrice(_ text: String) -> Double? {
        let cleaned = text
            .replacingOccurrences(of: "EUR", with: "")
            .replacingOccurrences(of: "€", with: "")
            .replacingOccurrences(of: " ", with: "")
            .replacingOccurrences(of: ",", with: ".")
        guard let value = Double(cleaned), value >= 0 else { return nil }
        return value
    }

    public static func parseWeightGrams(_ text: String) -> Double? {
        var cleaned = text.lowercased()
            .replacingOccurrences(of: " ", with: "")
            .replacingOccurrences(of: ",", with: ".")
        var factor = 1.0
        if cleaned.hasSuffix("kg") {
            factor = 1000.0
            cleaned = String(cleaned.dropLast(2))
        } else if cleaned.hasSuffix("g") {
            cleaned = String(cleaned.dropLast())
        }
        guard let value = Double(cleaned), value > 0 else { return nil }
        return value * factor
    }

    public static func pricePerKilo(price: Double, grams: Double) -> Double? {
        guard price >= 0, grams > 0 else { return nil }
        return price / (grams / 1000.0)
    }

    public static func compare(_ offers: [Offer]) -> [Offer] {
        offers
            .filter { $0.pricePerKilo != nil }
            .sorted { ($0.pricePerKilo ?? .infinity) < ($1.pricePerKilo ?? .infinity) }
    }

    public static func formatEURPerKilo(_ value: Double) -> String {
        String(format: "%.2f", value).replacingOccurrences(of: ".", with: ",")
            + " €/kg"
    }
}
