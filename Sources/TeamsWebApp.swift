import SwiftUI

@main
struct TeamsWebApp: App {
    @Environment(\.scenePhase) var scenePhase

    init() {
        NotificationPresenter.shared.configure()
    }

    var body: some Scene {
        WindowGroup {
            ContentView().ignoresSafeArea()
        }
        .onChange(of: scenePhase) { _, newPhase in
            switch newPhase {
            case .active:
                BackgroundAudio.shared.stop()
            case .background:
                BackgroundAudio.shared.start()
            default:
                break
            }
        }
    }
}
