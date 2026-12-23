import SwiftUI

@main
struct DongZuoKuApp: App {
    @StateObject private var catalog = CatalogStore()

    var body: some Scene {
        WindowGroup("动作库") {
            ContentView()
                .environmentObject(catalog)
                .frame(minWidth: 1080, minHeight: 680)
                .onAppear {
                    catalog.load()
                }
        }
        .defaultSize(width: 1280, height: 800)
        .commands {
            CommandGroup(replacing: .newItem) {}
            CommandGroup(replacing: .appInfo) {
                Button("关于动作库") {
                    NotificationCenter.default.post(name: .showAbout, object: nil)
                }
            }
        }

        Window("关于动作库", id: "about") {
            AboutView()
                .environmentObject(catalog)
                .frame(minWidth: 640, minHeight: 520)
        }
        .defaultSize(width: 720, height: 640)
    }
}

extension Notification.Name {
    static let showAbout = Notification.Name("DongZuoKu.showAbout")
}
