# InteractiveCalendarKit

A customizable SwiftUI calendar component for iOS.

## Features

• Month view
• Week view
• Interactive date selection
• Event indicators
• Swift Package Manager support

## Installation

In Xcode:

File → Add Package Dependencies

https://github.com/Mohd-Nafish/InteractiveCalendarKitt

## Usage

    import InteractiveCalendarKit
    struct ContentView: View {
        @State private var selectedDate = Date()
        var body: some View {
            InteractiveCalendarView(selectedDate: $selectedDate)
        }
    }




Screenshoot 

<img width="400" height="800" alt="Simulator Screenshot - iPhone 17 Pro - 2026-03-07 at 16 39 00" src="https://github.com/user-attachments/assets/2dd09e85-0bb3-4da6-b4ab-0be45f25c1cc" />


