import Foundation
import SwiftUI

public struct CalendarEvent: Identifiable {
    public let id = UUID()
    public let date: Date
    public let color: Color

    public init(date: Date, color: Color = .blue) {
        self.date = date
        self.color = color
    }
}
