import SwiftUI

struct MonthView: View {

    @ObservedObject var state: CalendarState

    private let columns = Array(repeating: GridItem(.flexible()), count: 7)
    private let rowHeight: CGFloat = 44

    private var days: [CalendarDay] {
        state.generator.generateMonth(for: state.visibleDate)
    }

    private var selectedWeekIndex: Int {
        guard let index = days.firstIndex(where: {
            Calendar.current.isDate($0.date, inSameDayAs: state.selectedDate)
        }) else { return 0 }

        return index / 7
    }

    var body: some View {
        LazyVGrid(columns: columns, spacing: 0) {
            ForEach(days) { day in
                DayCell(
                    day: day,
                    selectedDate: $state.selectedDate,
                    events: state.events
                )
                    .frame(height: rowHeight)
            }
        }
        .frame(height: state.mode == .month ? rowHeight * 6 : rowHeight)
        .clipped()
        .offset(y: state.mode == .month ? 0 : -CGFloat(selectedWeekIndex) * rowHeight)
        .animation(.easeInOut(duration: 0.3), value: state.mode)
    }
}
