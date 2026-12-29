import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack(spacing: 14) {
            Image(systemName: "swift")
                .font(.system(size: 50))
                .foregroundStyle(.white)
                .frame(width: 88, height: 88)
                .background(.orange.gradient, in: RoundedRectangle(cornerRadius: 22))
                .accessibilityHidden(true)

            Text(Greeting.text(for: "Swift"))
                .font(.largeTitle.bold())

            // Системний колір підпису змінюється разом із темою.
            Text("Тарас Лещишин")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .multilineTextAlignment(.center)
        .padding()
    }
}

#Preview {
    ContentView()
}
