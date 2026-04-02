//
//  ProfileViewModel.swift
//  0706012410021_week6_bmi
//
//  Created by student on 02/04/26.
//

import SwiftUI
import Foundation
import Combine

final class ProfileViewModel: ObservableObject {
    
    @Published var profile:     UserProfile = UserProfile()
    @Published var streak:      Int         = 0
    
    @AppStorage("is_dark_mode") var isDarkMode: Bool = false
    
    private enum Keys {
        static let profile      = "user_profile"
        static let streak       = "user_streak"
    }
    
    init() { load() }
    
    func incrementStreak() {
        streak += 1
        save()
    }
    
    func resetStreak() {
        streak = 0
        save()
    }
    
    func saveProfile(_ updated: UserProfile) {
        profile = updated
        save()
    }
    
    var displayName: String {
        profile.name.isEmpty ? "..." : profile.name
    }
    
    var bmiFormatted: String {
        profile.isEmpty ? "-" : String(format: "%.1f", profile.bmi)
    }
    
    var bmiCategoryLabel: String {
        profile.isEmpty ? "-" : profile.bmiCategory.rawValue
    }
    
    var bmrFormatted: String {
        profile.isEmpty ? "-" : String(format: "%.0f kal/hari", profile.bmr)
    }
    
    var weightFormatted: String {
        profile.isEmpty ? "-" : String(format: "%.1f kg", profile.weightInKg)
    }
    
    var heightFormatted: String {
        profile.isEmpty ? "-" : String(format: "%.1f cm", profile.heightInCm)
    }
    
    private func save() {
        if let encoded = try? JSONEncoder().encode(profile) {
            UserDefaults.standard.set(encoded, forKey: Keys.profile)
        }
        UserDefaults.standard.set(streak, forKey: Keys.streak)
    }
    
    private func load() {
        if let data     = UserDefaults.standard.data(forKey: Keys.profile),
           let decoded  = try? JSONDecoder().decode(UserProfile.self, from: data) {
            profile = decoded
        }
        streak      = UserDefaults.standard.integer(forKey: Keys.streak)
    }
}
