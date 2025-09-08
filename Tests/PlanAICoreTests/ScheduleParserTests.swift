import XCTest
@testable import PlanAICore

final class ScheduleParserTests: XCTestCase {
    func testDecodeSchedule() throws {
        let json = """
        {
            "schedule": [
                {"title": "Workout", "start": "2024-06-01T07:00:00Z", "end": "2024-06-01T08:00:00Z", "notes": "Cardio"},
                {"title": "Study", "start": "2024-06-01T09:00:00Z", "end": "2024-06-01T11:00:00Z"}
            ]
        }
        """.data(using: .utf8)!

        let decoder = JSONDecoder()
        let response = try decoder.decode(GeminiResponse.self, from: json)
        XCTAssertEqual(response.schedule.count, 2)
        XCTAssertEqual(response.schedule.first?.title, "Workout")
    }
}
