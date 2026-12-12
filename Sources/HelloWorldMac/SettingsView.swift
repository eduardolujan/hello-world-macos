import SwiftUI

struct SettingsView: View {
    @AppStorage("showCounter") private var showCounter = true

    var body: some View {
        Form {
            Toggle("Mostrar el contador", isOn: $showCounter)
        }
        .padding(20)
        .frame(width: 320)
    }
}
