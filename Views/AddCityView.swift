// Luan Nguyen
// CSE355
// Lab 7 - Extra Credit Lab
// Dr. Janaka Balasooriya
// https://canvas.asu.edu/courses/230930/assignments/6716587
//
//  AddCityView.swift
//  MyTravelJournal


//  Form for creating a new City.
// Allows entering name/description and pick a photo from the photo library
import SwiftUI
import PhotosUI

struct AddCityView: View {
    var onSave: (_ name: String, _ desc: String, _ imageData: Data?) -> Void

    @Environment(\.dismiss) private var dismiss

    // Form fields
    @State private var name = ""
    @State private var desc = ""

    // states
    @State private var selectedItem: PhotosPickerItem?
    @State private var pickedData: Data?

    var body: some View {
        NavigationStack {
            Form {
                // Text fields section
                Section("Info") {
                    TextField("City Name", text: $name)
                    TextField("Description", text: $desc, axis: .vertical)
                }

                // Photo selection and preview
                Section("Photo") {
                    HStack {
                        previewImage
                            .resizable()
                            .scaledToFill()
                            .frame(width: 80, height: 80)
                            .clipShape(RoundedRectangle(cornerRadius: 10))

                        PhotosPicker(selection: $selectedItem, matching: .images) {
                            Label("Choose Photo", systemImage: "photo.on.rectangle")
                        }
                        // Load the selected image's data asynchronously
                        .onChange(of: selectedItem) { _, item in
                            Task {
                                pickedData = try? await item?.loadTransferable(type: Data.self)
                            }
                        }
                    }
                }
            }
            .navigationTitle("Add City")
            .toolbar {
                // Cancel discards changes and closes the sheet
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                // Save passes data back via onSave and closes the sheet
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        onSave(name, desc, pickedData)
                        dismiss()
                    }
                    .disabled(name.isEmpty)
                }
            }
        }
    }

    private var previewImage: Image {
        if let data = pickedData, let ui = UIImage(data: data) {
            return Image(uiImage: ui)
        }
        return Image(systemName: "photo")
    }
}
