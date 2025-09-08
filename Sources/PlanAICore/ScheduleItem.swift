import Foundation

public struct ScheduleItem: Codable, Identifiable, Equatable {
    public let id: UUID
    public let title: String
    public let start: Date
    public let end: Date
    public let notes: String?

    public init(id: UUID = UUID(), title: String, start: Date, end: Date, notes: String? = nil) {
        self.id = id
        self.title = title
        self.start = start
        self.end = end
        self.notes = notes
    }
}
