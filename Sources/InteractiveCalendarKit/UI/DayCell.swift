import SwiftUI

struct DayCell: View {

    let day: CalendarDay
    @Binding var selectedDate: Date
    let events: [CalendarEvent]

    private var isSelected: Bool {
        Calendar.current.isDate(day.date, inSameDayAs: selectedDate)
    }

    private var dayEvents: [CalendarEvent] {
        events.filter {
            Calendar.current.isDate($0.date, inSameDayAs: day.date)
        }
    }

    var body: some View {
        VStack(spacing: 4) {

            Text("\(Calendar.current.component(.day, from: day.date))")
                .font(.system(size: 16, weight: isSelected ? .bold : .regular))

            HStack(spacing: 3) {
                ForEach(dayEvents.prefix(3)) { event in
                    Circle()
                        .fill(event.color)
                        .frame(width: 5, height: 5)
                }
            }
        }
        .frame(maxWidth: .infinity, minHeight: 44)
        .background(
            ZStack {
                if isSelected {
                    Circle()
                        .fill(Color.blue)
                        .frame(width: 36, height: 36)
                } else if day.isToday {
                    Circle()
                        .stroke(Color.blue, lineWidth: 1.5)
                        .frame(width: 36, height: 36)
                }
            }
        )
        .foregroundColor(day.isCurrentMonth ? .primary : .gray.opacity(0.4))
        .contentShape(Rectangle())
        .onTapGesture {
            selectedDate = day.date
        }
    }
}
