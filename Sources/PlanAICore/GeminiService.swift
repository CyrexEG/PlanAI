import FoundationNetworking
import Foundation

public struct TaskPrompt: Codable {
    public let title: String
    public let preferredTime: String
    public let durationMinutes: Int

    public init(title: String, preferredTime: String, durationMinutes: Int) {
        self.title = title
        self.preferredTime = preferredTime
        self.durationMinutes = durationMinutes
    }
}

public struct GeminiRequest: Codable {
    public let tasks: [TaskPrompt]
    public let constraints: [String: String]

    public init(tasks: [TaskPrompt], constraints: [String: String]) {
        self.tasks = tasks
        self.constraints = constraints
    }
}

public struct GeminiResponse: Codable {
    public struct ScheduleItemDTO: Codable {
        public let title: String
        public let start: String
        public let end: String
        public let notes: String?
    }
    public let schedule: [ScheduleItemDTO]
}

public final class GeminiService {
    private let apiKey: String
    private let session: URLSession

    public init(apiKey: String, session: URLSession = .shared) {
        self.apiKey = apiKey
        self.session = session
    }

    public func generateSchedule(prompt: GeminiRequest) async throws -> [ScheduleItem] {
        guard let url = URL(string: "https://generativelanguage.googleapis.com/v1beta/models/gemini-pro:generateContent?key=\(apiKey)") else {
            throw URLError(.badURL)
        }
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.addValue("application/json", forHTTPHeaderField: "Content-Type")
        request.httpBody = try JSONEncoder().encode(prompt)

        let (data, _) = try await session.data(for: request)
        let decoder = JSONDecoder()
        let response = try decoder.decode(GeminiResponse.self, from: data)

        let iso = ISO8601DateFormatter()
        return response.schedule.compactMap { dto -> ScheduleItem? in
            guard let start = iso.date(from: dto.start), let end = iso.date(from: dto.end) else { return nil }
            return ScheduleItem(title: dto.title, start: start, end: end, notes: dto.notes)
        }
    }
}
