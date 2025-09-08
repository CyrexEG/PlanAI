import Foundation
import PlanAICore

final class ScheduleViewModel: ObservableObject {
    @Published var items: [ScheduleItem] = []
    private let service: GeminiService

    init(service: GeminiService = GeminiService(apiKey: "YOUR_API_KEY")) {
        self.service = service
    }

    @MainActor
    func generateSampleSchedule() async {
        let prompt = GeminiRequest(tasks: [], constraints: [:])
        do {
            let schedule = try await service.generateSchedule(prompt: prompt)
            items = schedule
        } catch {
            print("Failed to generate schedule: \(error)")
        }
    }
}
