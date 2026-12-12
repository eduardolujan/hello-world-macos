import SwiftUI

struct AboutView: View {
    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: "hand.wave.fill")
                .font(.system(size: 64))
                .foregroundStyle(.tint)

            Text("Hello World")
                .font(.title)
                .fontWeight(.bold)

            Text("Versión 1.0.0")
                .foregroundStyle(.secondary)

            Text("App de ejemplo para macOS con SwiftUI y SwiftPM.")
                .multilineTextAlignment(.center)
                .foregroundStyle(.secondary)
        }
        .padding(30)
        .frame(width: 320)
    }
}
