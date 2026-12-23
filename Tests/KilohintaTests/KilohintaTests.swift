import XCTest
@testable import Kilohinta

final class KilohintaTests: XCTestCase {
    func testPricePerKilo() {
        XCTAssertEqual(Kilohinta.pricePerKilo(price: 6.00, grams: 500), 12.00)
        XCTAssertEqual(Kilohinta.pricePerKilo(price: 5.49, grams: 450) ?? 0,
                       12.20, accuracy: 0.001)
        XCTAssertNil(Kilohinta.pricePerKilo(price: 6.00, grams: 0))
    }

    func testParsing() {
        XCTAssertEqual(Kilohinta.parsePrice("5,49 €"), 5.49)
        XCTAssertEqual(Kilohinta.parseWeightGrams("450 g"), 450)
        XCTAssertEqual(Kilohinta.parseWeightGrams("1 kg"), 1000)
    }

    func testCompareAndFormat() {
        let ranked = Kilohinta.compare([
            Kilohinta.Offer(name: "Coffee A", price: 6.00, grams: 500),
            Kilohinta.Offer(name: "Coffee B", price: 5.49, grams: 450),
            Kilohinta.Offer(name: "Coffee C", price: 11.00, grams: 1000),
        ])
        XCTAssertEqual(ranked.map(\.name), ["Coffee C", "Coffee A", "Coffee B"])
        XCTAssertEqual(Kilohinta.formatEURPerKilo(ranked.last!.pricePerKilo!),
                       "12,20 €/kg")
    }
}
