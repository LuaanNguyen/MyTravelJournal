// Luan Nguyen
// CSE355
// Lab 7 - Extra Credit Lab
// Dr. Janaka Balasooriya
// https://canvas.asu.edu/courses/230930/assignments/6716587
//
//  MyTravelJournalApp.swift
//  MyTravelJournal

import SwiftUI
import SwiftData

@main
struct MyTravelJournalApp: App {
    var body: some Scene {
        WindowGroup {
            CityListView()
        }
        // Attach SwiftData persistence
        .modelContainer(for: City.self)
    }
}
