// Luan Nguyen
// CSE355
// Lab 7 - Extra Credit Lab
// Dr. Janaka Balasooriya
// https://canvas.asu.edu/courses/230930/assignments/6716587
//
//  CityRowView.swift
//  MyTravelJournal

import SwiftUI

struct CityRowView: View {
    // The city represented by this row
    let city: City

    var body: some View {
        HStack(spacing: 12) {
            // Thumbnail image
            imageFromData(city.imageData)
                .resizable()
                .scaledToFill()
                .frame(width: 56, height: 56)
                .clipShape(RoundedRectangle(cornerRadius: 10))

            // Information about city
            VStack(alignment: .leading) {
                Text(city.name).font(.headline)
                Text(city.desc)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
        }
    }
}
