import XCTest
import UIKit

final class Lab1UITests: XCTestCase {
    @MainActor
    func testGreetingAfterRotation() {
        let app = XCUIApplication()
        let device = XCUIDevice.shared
        device.orientation = .portrait
        defer { device.orientation = .portrait }
        app.launch()

        // Запустіть тест на iPhone та iPad. Знімки зберігаються у звіті Xcode.
        for orientation in [UIDeviceOrientation.portrait, .landscapeLeft] {
            device.orientation = orientation
            let title = app.staticTexts["Привіт, Swift!"]
            let subtitle = app.staticTexts["Тарас Лещишин"]
            XCTAssertTrue(title.waitForExistence(timeout: 5))
            XCTAssertTrue(subtitle.waitForExistence(timeout: 5))

            let shot = XCTAttachment(screenshot: app.screenshot())
            shot.name = orientation == .portrait ? "Вертикально" : "Горизонтально"
            shot.lifetime = .keepAlways
            add(shot)
        }
    }
}
