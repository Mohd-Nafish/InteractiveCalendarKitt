import Foundation
import Combine

public final class CalendarState: ObservableObject {

    @Published public var selectedDate: Date
    @Published public var visibleDate: Date
    @Published public var mode: CalendarMode = .month
    @Published public var events: [CalendarEvent] = []


    public let generator: CalendarGenerator

    public init(
        selectedDate: Date = Date(),
        generator: CalendarGenerator = CalendarGenerator()
    ) {
        self.selectedDate = selectedDate
        self.visibleDate = selectedDate
        self.generator = generator
    }

    public func toggleMode() {
        mode = mode == .month ? .week : .month
    }

    public func nextMonth() {
        visibleDate = Calendar.current.date(byAdding: .month, value: 1, to: visibleDate) ?? visibleDate
    }

    public func previousMonth() {
        visibleDate = Calendar.current.date(byAdding: .month, value: -1, to: visibleDate) ?? visibleDate
    }
}
