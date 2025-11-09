// Luan Nguyen
// CSE355
// Lab 7 - Extra Credit Lab
// Dr. Janaka Balasooriya
// https://canvas.asu.edu/courses/230930/assignments/6716587
//
//  CityViewModel.swift
//  MyTravelJournal



import SwiftUI
import SwiftData
import Combine

@MainActor
final class CityViewModel: ObservableObject {
    // -------- Inserts a new City  ----------

    func addCity(name: String, desc: String, imageData: Data?, context: ModelContext) {
        let city = City(
            name: name.trimmingCharacters(in: .whitespacesAndNewlines),
            desc: desc.trimmingCharacters(in: .whitespacesAndNewlines),
            imageData: imageData
        )
        
        context.insert(city)

        try? context.save()
    }

    //---------  Deletes City --------

    func deleteCities(at offsets: IndexSet, from cities: [City], context: ModelContext) {
        for i in offsets {
            context.delete(cities[i])
        }
        
        try? context.save()
    }
}
