import SwiftUI

struct CalendarHeaderView: View {

    @ObservedObject var state: CalendarState

    private var monthTitle: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMMM yyyy"
        return formatter.string(from: state.visibleDate)
    }

    var body: some View {
        HStack {
            Button("<") {
                state.previousMonth()
            }

            Spacer()

            Text(monthTitle)
                .font(.headline)
                .onTapGesture {
                    state.toggleMode()
                }

            Spacer()

            Button(">") {
                state.nextMonth()
            }
        }
    }
}
