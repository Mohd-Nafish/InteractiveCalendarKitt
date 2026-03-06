import SwiftUI

struct WeekView: View {

    @ObservedObject var state: CalendarState

    private var days: [CalendarDay] {
        state.generator.generateWeek(for: state.selectedDate)
    }

    var body: some View {
        HStack(spacing: 0) {
            ForEach(days) { day in
                DayCell(
                    day: day,
                    selectedDate: $state.selectedDate,
                    events: state.events
                )
            }
        }
    }
}
