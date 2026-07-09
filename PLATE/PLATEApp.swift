import SwiftUI

@main
struct PLATEApp: App {
    var body: some Scene {
        WindowGroup {
            RootView()
                .preferredColorScheme(.light)   // warm-paper guide, always light
        }
    }
}
