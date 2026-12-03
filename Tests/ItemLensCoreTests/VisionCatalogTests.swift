import XCTest
@testable import ItemLensCore

final class VisionCatalogTests: XCTestCase {
    func testFiltersLowConfidenceAndCategorizesAssets() {
        let items = VisionCatalog.classify(observations: [
            ("Laptop", 0.94),
            ("Blur", 0.25),
            ("Keyboard", 0.81)
        ])
        XCTAssertEqual(items.count, 2)
        XCTAssertEqual(items.first?.label, "Laptop")
        XCTAssertEqual(items.first?.category, "IT Asset")
    }
}
