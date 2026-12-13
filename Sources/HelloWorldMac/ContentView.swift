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

            Text("Made with SwiftUI")
                .foregroundStyle(.secondary)

            if showCounter {
                Button("Clicks: \(counter.count)") {
                    counter.increment()
                }
                .buttonStyle(.borderedProminent)

                Button("Reset") {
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
                    Label("About", systemImage: "info.circle")
                }
            }
        }
    }
}
