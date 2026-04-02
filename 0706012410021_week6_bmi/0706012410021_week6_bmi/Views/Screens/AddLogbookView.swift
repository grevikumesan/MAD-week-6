//
//  AddLogBookView.swift
//  0706012410021_week6_bmi
//
//  Created by student on 02/04/26.
//

import SwiftUI
import PhotosUI

struct AddLogbookView: View {
    @EnvironmentObject private var logbookVM: LogbookViewModel
    @Environment(\.dismiss) private var dismiss

    @State private var foodName:      String            = ""
    @State private var caloriesStr:   String            = ""
    @State private var date:          Date              = .now
    @State private var selectedImage: UIImage?          = nil
    @State private var pickerItem:    PhotosPickerItem? = nil

    var body: some View {
        NavigationStack {
            Form {
                photoSection
                foodInfoSection
                dateSection
            }
            .navigationTitle("Tambah Makanan")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Batal") { dismiss() }
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Simpan") { saveEntry() }
                        .fontWeight(.semibold)
                        .disabled(!canSave)
                }
            }
            .onChange(of: pickerItem) { _, newItem in
                Task {
                    if let data    = try? await newItem?.loadTransferable(type: Data.self),
                       let uiImage = UIImage(data: data) {
                        selectedImage = uiImage
                    }
                }
            }
        }
    }

    private var photoSection: some View {
        Section(header: Text("Foto Makanan")) {
            if let image = selectedImage {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFit()
                    .frame(maxHeight: 200)
                    .clipShape(RoundedRectangle(cornerRadius: 10))

                Button(role: .destructive) {
                    selectedImage = nil
                    pickerItem    = nil
                } label: {
                    Label("Hapus Foto", systemImage: "trash")
                }

                PhotosPicker(selection: $pickerItem, matching: .images) {
                    Label("Ganti Foto", systemImage: "photo.badge.arrow.down")
                }
            } else {
                PhotosPicker(selection: $pickerItem, matching: .images) {
                    Label("Pilih Foto", systemImage: "photo.badge.arrow.down")
                }
            }
        }
    }

    private var foodInfoSection: some View {
        Section(header: Text("Info Makanan")) {
            TextField("Nama Makanan", text: $foodName)
            HStack {
                TextField("Kalori", text: $caloriesStr)
                    .keyboardType(.numberPad)
                Text("kcal").foregroundStyle(.secondary)
            }
        }
    }

    private var dateSection: some View {
        Section(header: Text("Tanggal")) {
            DatePicker(
                "Pilih Tanggal",
                selection: $date,
                displayedComponents: .date
            )
            .datePickerStyle(.graphical)
            .labelsHidden()
        }
    }

    private var canSave: Bool {
        !foodName.trimmingCharacters(in: .whitespaces).isEmpty &&
        Int(caloriesStr) != nil
    }

    private func saveEntry() {
        guard let calories = Int(caloriesStr) else { return }
        let entry = LogbookEntry(
            foodName:  foodName.trimmingCharacters(in: .whitespaces),
            calories:  calories,
            date:      date,
            imageData: selectedImage?.jpegData(compressionQuality: 0.8)
        )
        logbookVM.addEntry(entry)
        dismiss()
    }
}

#Preview {
    AddLogbookView()
        .environmentObject(LogbookViewModel())
}
