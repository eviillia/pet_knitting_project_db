
import SwiftUI
import SwiftData

@main
struct pet_db_App: App {
    var body: some Scene {
        WindowGroup {
            AppView()
        }
        .modelContainer(for: [ MyProject.self, Difficulty.self, WorkStatus.self])
    }
}

