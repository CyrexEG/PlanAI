import Foundation

struct Task: Codable {
    var title: String
    var durationMinutes: Int
}

struct ScheduledTask: Codable {
    var title: String
    var start: Date
    var end: Date
    var notification: String
}

struct Planner {
    static func schedule(tasks: [Task], start: Date) -> [ScheduledTask] {
        var currentStart = start
        var result: [ScheduledTask] = []
        for task in tasks {
            let end = Calendar.current.date(byAdding: .minute, value: task.durationMinutes, to: currentStart) ?? currentStart
            let scheduled = ScheduledTask(title: task.title,
                                           start: currentStart,
                                           end: end,
                                           notification: "Time for \(task.title)")
            result.append(scheduled)
            currentStart = end
        }
        return result
    }
}
