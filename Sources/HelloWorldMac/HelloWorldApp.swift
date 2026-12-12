import SwiftUI

@main
struct HelloWorldApp: App {
    var body: some Scene {
        WindowGroup("Hello World") {
            ContentView()
        }

        Window("Acerca de Hello World", id: "about") {
            AboutView()
        }
        .windowResizability(.contentSize)
        .defaultPosition(.center)

        Settings {
            SettingsView()
        }
    }
}
