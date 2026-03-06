import SwiftUI

public struct InteractiveCalendarView: View {

    @Binding private var selectedDate: Date
    private var events: [CalendarEvent]

    @StateObject private var internalState: CalendarState

    public init(
        selectedDate: Binding<Date>,
        events: [CalendarEvent] = []
    ) {
        self._selectedDate = selectedDate
        self.events = events
        _internalState = StateObject(
            wrappedValue: CalendarState(selectedDate: selectedDate.wrappedValue)
        )
    }

    public var body: some View {
        VStack(spacing: 16) {

            CalendarHeaderView(state: internalState)

            WeekdayHeaderView()

            MonthView(state: internalState)
        }
        .onChange(of: selectedDate) {
            internalState.selectedDate = $0
        }
        .onChange(of: internalState.selectedDate) {
            selectedDate = $0
        }
    }
}
