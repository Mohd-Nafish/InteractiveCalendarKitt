import Foundation

public struct CalendarDay: Identifiable, Equatable {
    public let id = UUID()
    public let date: Date
    public let isCurrentMonth: Bool
    public let isToday: Bool
}
