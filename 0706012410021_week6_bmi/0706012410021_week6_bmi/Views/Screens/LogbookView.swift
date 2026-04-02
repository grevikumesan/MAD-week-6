//
//  LogBookView.swift
//  0706012410021_week6_bmi
//
//  Created by student on 02/04/26.
//

import SwiftUI

struct LogbookView: View {
    @EnvironmentObject private var profileVM:  ProfileViewModel
    @EnvironmentObject private var logbookVM: LogbookViewModel

    @State private var showAddLogbook = false

    var body: some View {
        NavigationStack {
            List {
                greetingSection
                calorieSummarySection

                if logbookVM.isEmpty {
                    emptyEntriesSection
                } else {
                    entriesByDaySection
                }
            }
            .listStyle(.insetGrouped)
            .navigationTitle("Logbook Makanan")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        showAddLogbook = true
                    } label: {
                        Image(systemName: "plus").fontWeight(.bold)
                    }
                }
            }
            .sheet(isPresented: $showAddLogbook) {
                AddLogbookView()
            }
        }
    }

    private var greetingSection: some View {
        Section {
            Text("Hi, \(profileVM.displayName)!")
                .font(.headline)
        }
    }

    private var calorieSummarySection: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Ringkasan Kalori Harian")
                .font(.headline)
                .foregroundStyle(.primary)
            
            if logbookVM.isEmpty {
                Text("Belum ada data logbook.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            } else {
                summaryHeaderRow
                summaryDayRows
                summaryMeanRow
            }
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(.systemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .padding(.horizontal)
    }

    private var summaryHeaderRow: some View {
        HStack {
            Text("Tanggal").font(.caption).foregroundStyle(.secondary)
            Spacer()
            Text("Total").font(.caption).foregroundStyle(.secondary)
            Text("Entri").font(.caption).foregroundStyle(.secondary)
                .frame(width: 40, alignment: .trailing)
        }
    }

    private var summaryDayRows: some View {
        ForEach(logbookVM.entriesByDay, id: \.date) { group in
            HStack {
                Text(group.date, style: .date).font(.subheadline)
                Spacer()
                Text(logbookVM.totalCaloriesFormatted(for: group.date))
                    .font(.subheadline)
                Text("\(logbookVM.entryCount(for: group.date))")
                    .font(.subheadline)
                    .frame(width: 40, alignment: .trailing)
            }
        }
    }

    private var summaryMeanRow: some View {
        HStack {
            Text("Rata-rata / hari").font(.subheadline).fontWeight(.semibold)
            Spacer()
            Text(logbookVM.meanCaloriesFormatted).font(.subheadline).fontWeight(.semibold)
            Spacer()
                .frame(width: 47)
        }
    }

    private var emptyEntriesSection: some View {
        Section {
            Text("Belum ada makanan tercatat. Tekan + untuk mulai.")
                .foregroundStyle(.secondary)
                .font(.subheadline)
        }
    }

    @ViewBuilder
    private var entriesByDaySection: some View {
        ForEach(logbookVM.entriesByDay, id: \.date) { group in
            Section(header: Text(group.date, style: .date)) {
                ForEach(group.entries) { entry in
                    LogbookEntryRow(entry: entry)
                }
            }
        }
    }
}

#Preview {
    LogbookView()
        .environmentObject(ProfileViewModel())
        .environmentObject(LogbookViewModel())
}
