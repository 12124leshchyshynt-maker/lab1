import XCTest

final class Lab1UITests: XCTestCase {
    @MainActor
    func testGreeting() {
        let app = XCUIApplication()
        app.launch()
        XCTAssertTrue(app.staticTexts["Hello, world!"].waitForExistence(timeout: 5))
    }
}
