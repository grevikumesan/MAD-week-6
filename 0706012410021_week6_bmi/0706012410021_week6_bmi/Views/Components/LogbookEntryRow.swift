//
//  LogbookEntryRow.swift
//  0706012410021_week6_bmi
//
//  Created by student on 02/04/26.
//

import SwiftUI

struct LogbookEntryRow: View {
    @EnvironmentObject private var logbookVM: LogbookViewModel
    let entry: LogbookEntry

    var body: some View {
        HStack(spacing: 12) {
            foodThumbnail
                .frame(width: 56, height: 56)
                .clipShape(RoundedRectangle(cornerRadius: 8))

            VStack(alignment: .leading, spacing: 4) {
                Text(entry.foodName)
                    .font(.subheadline)
                    .fontWeight(.semibold)
                Text("\(entry.calories) kal")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            Button("Hapus") {
                withAnimation { logbookVM.deleteEntry(entry) }
            }
            .foregroundStyle(.red)
            .font(.subheadline)
        }
        .padding(.vertical, 4)
    }

    @ViewBuilder
    private var foodThumbnail: some View {
        if let data = entry.imageData, let uiImage = UIImage(data: data) {
            Image(uiImage: uiImage)
                .resizable()
                .scaledToFill()
        } else {
            ZStack {
                Color(.systemGray5)
                Image(systemName: "fork.knife").foregroundStyle(.secondary)
            }
        }
    }
}

#Preview {
    let entry = LogbookEntry(
        foodName: "Soto Ayam",
        calories: 400,
        date: .now,
        imageData: nil
    )
    return List {
        LogbookEntryRow(entry: entry)
            .environmentObject(LogbookViewModel())
    }
}
