import Foundation

public struct CalendarGenerator {

    private let calendar: Calendar

    public init(calendar: Calendar = .current) {
        self.calendar = calendar
    }

    public func generateMonth(for date: Date) -> [CalendarDay] {
        guard let monthInterval = calendar.dateInterval(of: .month, for: date),
              let firstOfMonth = calendar.date(from: calendar.dateComponents([.year, .month], from: date))
        else { return [] }

        let weekday = calendar.component(.weekday, from: firstOfMonth)
        let offset = (weekday - calendar.firstWeekday + 7) % 7

        guard let startDate = calendar.date(byAdding: .day, value: -offset, to: firstOfMonth)
        else { return [] }

        return (0..<42).compactMap { index in
            guard let currentDate = calendar.date(byAdding: .day, value: index, to: startDate)
            else { return nil }

            return CalendarDay(
                date: currentDate,
                isCurrentMonth: calendar.isDate(currentDate, equalTo: date, toGranularity: .month),
                isToday: calendar.isDateInToday(currentDate)
            )
        }
    }

    public func generateWeek(for date: Date) -> [CalendarDay] {
        guard let weekInterval = calendar.dateInterval(of: .weekOfYear, for: date)
        else { return [] }

        return (0..<7).compactMap { index in
            guard let currentDate = calendar.date(byAdding: .day, value: index, to: weekInterval.start)
            else { return nil }

            return CalendarDay(
                date: currentDate,
                isCurrentMonth: true,
                isToday: calendar.isDateInToday(currentDate)
            )
        }
    }
}
