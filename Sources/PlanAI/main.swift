import Foundation

let tasks = [
    Task(title: "Morning Workout", durationMinutes: 30),
    Task(title: "Study", durationMinutes: 60),
    Task(title: "Work on Project", durationMinutes: 120)
]

let formatter = ISO8601DateFormatter()
let startDate = formatter.date(from: "2024-01-01T09:00:00Z")!
let schedule = Planner.schedule(tasks: tasks, start: startDate)

let encoder = JSONEncoder()
encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
encoder.dateEncodingStrategy = .iso8601

struct Output: Codable { let schedule: [ScheduledTask] }
let output = Output(schedule: schedule)

if let jsonData = try? encoder.encode(output), let jsonString = String(data: jsonData, encoding: .utf8) {
    print(jsonString)
}
