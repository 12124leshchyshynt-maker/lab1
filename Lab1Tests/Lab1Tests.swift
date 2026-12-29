import Testing
@testable import Lab1

struct Lab1Tests {
    @Test @MainActor
    func createsContentView() {
        _ = ContentView()
    }
}
