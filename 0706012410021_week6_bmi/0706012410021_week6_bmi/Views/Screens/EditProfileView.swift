//
//  EditProfileView.swift
//  0706012410021_week6_bmi
//
//  Created by student on 02/04/26.
//

import SwiftUI

struct EditProfileView: View {
    @EnvironmentObject private var profileVM: ProfileViewModel
    @Environment(\.dismiss) private var dismiss

    @State private var name:       String     = ""
    @State private var ageStr:     String     = ""
    @State private var gender:     Gender     = .male
    @State private var weightStr:  String     = ""
    @State private var weightUnit: WeightUnit = .kg
    @State private var heightStr:  String     = ""
    @State private var heightUnit: HeightUnit = .cm

    var body: some View {
        Form {
            personalDataSection
            weightSection
            heightSection
        }
        .navigationTitle("Edit Profil")
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                Button {
                    saveAndGoBack()
                } label: {
                    HStack(spacing: 4) {
                        Image(systemName: "chevron.left")
                        Text("Kembali")
                    }
                }
            }
        }
        .onAppear { populateFields() }
    }

    private var personalDataSection: some View {
        Section(header: Text("Data Pribadi")) {
            TextField("Nama", text: $name)

            HStack {
                TextField("Umur", text: $ageStr)
                    .keyboardType(.numberPad)
                Text("tahun").foregroundStyle(.secondary)
            }

            Picker("Gender", selection: $gender) {
                ForEach(Gender.allCases) { g in
                    Text(g.rawValue).tag(g)
                }
            }
        }
    }

    private var weightSection: some View {
        Section(header: Text("Berat Badan")) {
            HStack {
                TextField("Berat badan", text: $weightStr)
                    .keyboardType(.decimalPad)

                Picker("", selection: $weightUnit) {
                    ForEach(WeightUnit.allCases) { u in
                        Text(u.rawValue).tag(u)
                    }
                }
                .pickerStyle(.segmented)
                .frame(width: 100)
            }

            if let w = Double(weightStr) {
                Text(String(format: "= %.2f kg (standar)", weightUnit.toKg(w)))
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
    }

    private var heightSection: some View {
        Section(header: Text("Tinggi Badan")) {
            HStack {
                TextField("Tinggi badan", text: $heightStr)
                    .keyboardType(.decimalPad)

                Picker("", selection: $heightUnit) {
                    ForEach(HeightUnit.allCases) { u in
                        Text(u.rawValue).tag(u)
                    }
                }
                .pickerStyle(.segmented)
                .frame(width: 110)
            }

            if let h = Double(heightStr) {
                Text(String(format: "= %.2f cm (standar)", heightUnit.toCm(h)))
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
    }

    private func populateFields() {
        let p      = profileVM.profile
        name       = p.name
        ageStr     = p.age > 0    ? String(p.age)    : ""
        gender     = p.gender
        weightStr  = p.weight > 0 ? String(p.weight) : ""
        weightUnit = p.weightUnit
        heightStr  = p.height > 0 ? String(p.height) : ""
        heightUnit = p.heightUnit
    }

    private func saveAndGoBack() {
        var updated        = profileVM.profile
        updated.name       = name.trimmingCharacters(in: .whitespaces)
        updated.age        = Int(ageStr)       ?? 0
        updated.gender     = gender
        updated.weight     = Double(weightStr) ?? 0
        updated.weightUnit = weightUnit
        updated.height     = Double(heightStr) ?? 0
        updated.heightUnit = heightUnit
        profileVM.saveProfile(updated)
        dismiss()
    }
}

#Preview {
    EditProfileView()
        .environmentObject(ProfileViewModel())
}
