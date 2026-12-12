import SwiftUI
import HelloWorldCore

struct ContentView: View {
    @Environment(\.openWindow) private var openWindow
    @AppStorage("showCounter") private var showCounter = true
    @State private var counter = Counter()

    var body: some View {
        VStack(spacing: 16) {
            Text("Hello, macOS! 👋")
                .font(.largeTitle)
                .fontWeight(.bold)

            Text("Hecho con SwiftUI")
                .foregroundStyle(.secondary)

            if showCounter {
                Button("Clics: \(counter.count)") {
                    counter.increment()
                }
                .buttonStyle(.borderedProminent)

                Button("Reiniciar") {
                    counter.reset()
                }
                .buttonStyle(.link)
            }
        }
        .padding(40)
        .frame(minWidth: 420, minHeight: 260)
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Button {
                    openWindow(id: "about")
                } label: {
                    Label("Acerca de", systemImage: "info.circle")
                }
            }
        }
    }
}
