//
//  ProfileView.swift
//  0706012410021_week6_bmi
//
//  Created by student on 02/04/26.
//

import SwiftUI

struct ProfileView: View {
    @EnvironmentObject private var profileVM: ProfileViewModel

    var body: some View {
        NavigationStack {
            List {
                streakSection
                profileSummarySection
                bmiSection
                settingsSection
            }
            .listStyle(.insetGrouped)
            .navigationTitle("Profil Saya")
            .navigationBarTitleDisplayMode(.large)
        }
    }

    private var streakSection: some View {
        Section(header: Text("Daily Streak")) {
            HStack {
                Text("Daily Streak").font(.subheadline)
                Spacer()
                Text("\(profileVM.streak) hari")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                Button {
                    profileVM.incrementStreak()
                } label: {
                    Text("+1")
                        .font(.subheadline)
                        .fontWeight(.semibold)
                        .foregroundStyle(.blue)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 6)
                        .background(Color(.systemGray5))
                        .clipShape(Capsule())
                }
                .buttonStyle(.plain)
            }

            Button(role: .destructive) {
                profileVM.resetStreak()
            } label: {
                Text("Reset Streak").fontWeight(.semibold)
            }
        }
    }

    @ViewBuilder
    private var profileSummarySection: some View {
        Section(header: Text("Rangkuman Profil")) {
            if profileVM.profile.isEmpty {
                Text("Belum ada data. Tekan Edit Profil untuk mengisi.")
                    .foregroundStyle(.secondary)
                    .font(.subheadline)
            } else {
                ProfileRow(label: "Nama",             value: profileVM.profile.name)
                ProfileRow(label: "Umur",             value: "\(profileVM.profile.age) tahun")
                ProfileRow(label: "Gender",           value: profileVM.profile.gender.rawValue)
                ProfileRow(label: "Berat",            value: profileVM.weightFormatted)
                ProfileRow(label: "Tinggi",           value: profileVM.heightFormatted)
                ProfileRow(label: "Kebutuhan Kalori", value: profileVM.bmrFormatted)
            }
        }
    }

    private var bmiSection: some View {
        Section(header: Text("BMI")) {
            ProfileRow(label: "Indeks Massa Tubuh", value: profileVM.bmiFormatted)
            ProfileRow(label: "Kategori",           value: profileVM.bmiCategoryLabel)
        }
    }

    private var settingsSection: some View {
        Section(header: Text("Pengaturan")) {
            NavigationLink("Edit Profil") {
                EditProfileView()
            }
            Toggle("Tema Gelap", isOn: $profileVM.isDarkMode)
        }
    }
}

#Preview {
    ProfileView()
        .environmentObject(ProfileViewModel())
}
