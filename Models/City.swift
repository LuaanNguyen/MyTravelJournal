//
//  City.swift
//  MyTravelJournal
//
//  Created by Luan Thien Nguyen on 11/8/25.
//
//  SwiftData model representing a travel memory for a city, including
//  a name, description, and optional image data stored with external storage.

import Foundation
import SwiftData

@Model
final class City {
    // Display name of the city (used for sorting and navigation titles)
    var name: String

    // Free-form description of the memory or notes about the city
    var desc: String

    // Optional photo for the city. External storage keeps large blobs out of the main store.
    @Attribute(.externalStorage) var imageData: Data?

    init(name: String, desc: String, imageData: Data? = nil) {
        self.name = name
        self.desc = desc
        self.imageData = imageData
    }
}
