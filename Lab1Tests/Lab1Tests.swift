import Testing
@testable import Lab1

struct Lab1Tests {
    @Test
    func greetingWithName() {
        #expect(Greeting.text(for: "Swift") == "Привіт, Swift!")
        #expect(Greeting.text(for: "  Swift  ") == "Привіт, Swift!")
    }

    @Test
    func greetingWithoutName() {
        #expect(Greeting.text(for: nil) == "Привіт!")
        #expect(Greeting.text(for: "") == "Привіт!")
        #expect(Greeting.text(for: "  \n ") == "Привіт!")
    }
}
