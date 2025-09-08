import SwiftUI
import PlanAICore

@main
struct PlanAIApp: App {
    @StateObject private var viewModel = ScheduleViewModel()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(viewModel)
        }
    }
}
