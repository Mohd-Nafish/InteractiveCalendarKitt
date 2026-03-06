import SwiftUI

struct WeekdayHeaderView: View {

    private let symbols = Calendar.current.shortStandaloneWeekdaySymbols

    var body: some View {
        HStack {
            ForEach(symbols, id: \.self) { day in
                Text(day)
                    .font(.caption)
                    .fontWeight(.medium)
                    .frame(maxWidth: .infinity)
                    .foregroundColor(.gray)
            }
        }
        .padding(.bottom, 8)
    }
}
