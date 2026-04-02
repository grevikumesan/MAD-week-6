//
//  LogbookViewModel.swift
//  0706012410021_week6_bmi
//
//  Created by student on 02/04/26.
//

import Foundation
import Combine

final class LogbookViewModel: ObservableObject {
    
    @Published var entries: [LogbookEntry] = []
    private let storageKey = "logbook_entries"
    
    init() { load() }
    
    func addEntry(_ entry: LogbookEntry) {
        entries.append(entry)
        save()
    }
    
    func deleteEntry(_ entry: LogbookEntry) {
        entries.removeAll { $0.id == entry.id }
        save()
    }
    
    var entriesByDay: [(date: Date, entries: [LogbookEntry])] {
        let calendar = Calendar.current
        let grouped = Dictionary(grouping: entries) {
            calendar.startOfDay(for: $0.date)
        }
        return grouped
            .map { (date: $0.key, entries: $0.value ) }
            .sorted { $0.date > $1.date }
    }
    
    func totalCalories(for day: Date) -> Int {
        let calendar = Calendar.current
        return entries
            .filter { calendar.isDate($0.date, inSameDayAs: day)}
            .reduce(0) { $0 + $1.calories}
    }
    
    func entryCount(for day: Date) -> Int {
        let calendar = Calendar.current
        return entries
            .filter { calendar.isDate($0.date, inSameDayAs: day)}
            .count
    }
    
    var meanCaloriesPerDay: Double {
        let days = entriesByDay
        guard !days.isEmpty else { return 0 }
        let total = days.reduce(0) { $0 + totalCalories(for: $1.date) }
        return Double(total) / Double(days.count)
    }
    
    func totalCaloriesFormatted(for day: Date) -> String {
        "\(totalCalories(for: day)) kal"
    }
    
    var meanCaloriesFormatted: String {
        String(format: "%.0f kal", meanCaloriesPerDay)
    }
    
    var isEmpty: Bool { entries.isEmpty }
    
    private func save() {
        if let encoded = try? JSONEncoder().encode(entries) {
            UserDefaults.standard.set(encoded, forKey: storageKey)
        }
    }
    
    private func load() {
        if let data     = UserDefaults.standard.data(forKey: storageKey),
           let decoded  = try? JSONDecoder().decode([LogbookEntry].self, from: data) {
            entries = decoded
        }
    }
}
