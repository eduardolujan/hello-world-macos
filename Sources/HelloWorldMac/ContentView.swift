import SwiftUI

struct ContentView: View {
    @State private var count = 0

    var body: some View {
        VStack(spacing: 16) {
            Text("Hello, macOS! 👋")
                .font(.largeTitle)
                .fontWeight(.bold)

            Text("Hecho con SwiftUI")
                .foregroundStyle(.secondary)

            Button("Clics: \(count)") {
                count += 1
            }
            .buttonStyle(.borderedProminent)
        }
        .padding(40)
        .frame(minWidth: 420, minHeight: 260)
    }
}
