import XCTest
@testable import PlanAI

final class PlannerTests: XCTestCase {
    func testScheduleGeneratesSequentialTimes() throws {
        let tasks = [Task(title: "A", durationMinutes: 30), Task(title: "B", durationMinutes: 30)]
        let start = ISO8601DateFormatter().date(from: "2024-01-01T08:00:00Z")!
        let schedule = Planner.schedule(tasks: tasks, start: start)
        XCTAssertEqual(schedule.count, 2)
        XCTAssertEqual(schedule[0].title, "A")
        XCTAssertEqual(schedule[1].start, schedule[0].end)
    }
}
