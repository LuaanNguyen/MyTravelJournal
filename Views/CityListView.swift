// Luan Nguyen
// CSE355
// Lab 7 - Extra Credit Lab
// Dr. Janaka Balasooriya
// https://canvas.asu.edu/courses/230930/assignments/6716587
//
//  CityListView.swift
//  MyTravelJournal

import SwiftUI
import SwiftData

struct CityListView: View {
    @Environment(\.modelContext) private var context
    @Query(sort: \City.name) private var cities: [City]
    @State private var showingAdd = false

    @StateObject private var vm = CityViewModel()

    var body: some View {
        NavigationStack {
            Group {
                if cities.isEmpty {
                    // when there are no saved cities yet
                    ContentUnavailableView(
                        "No memory yet.",
                        systemImage: "globe.americas",
                        description: Text("Add your first travel memory.")
                    )
                } else {
                    // List of saved cities (swipe left to delete)
                    List {
                        ForEach(cities) { city in
                            NavigationLink(value: city) {
                                CityRowView(city: city)
                            }
                        }
                        .onDelete { offsets in
                            vm.deleteCities(at: offsets, from: cities, context: context)
                        }
                    }
                }
            }
            .navigationTitle("My Travel Journal 🌎")
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    EditButton()
                } // Edit button to enable delete mode
                
                ToolbarItem(placement: .topBarTrailing) { // Add button to present the AddCityView sheet
                    Button {
                        showingAdd = true
                    } label: {
                        Label("Add City", systemImage: "plus")
                    }
                }
            }
            .navigationDestination(for: City.self) { city in
                CityDetailView(city: city)
            }
            .sheet(isPresented: $showingAdd) {
                AddCityView { name, desc, imageData in
                    vm.addCity(name: name, desc: desc, imageData: imageData, context: context)
                }
            }
        }
    }
}
