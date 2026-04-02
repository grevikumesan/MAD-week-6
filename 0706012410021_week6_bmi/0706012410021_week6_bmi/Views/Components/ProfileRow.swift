//
//  ProfileRow.swift
//  0706012410021_week6_bmi
//
//  Created by student on 02/04/26.
//

import SwiftUI

struct ProfileRow: View {
    
    let label: String
    let value: String
    
    var body: some View {
        HStack {
            Text(label).font(.subheadline)
            Spacer()
            Text(value)
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.trailing)
        }
    }
}

#Preview {
    List {
        ProfileRow(label: "Nama", value: "Kevin")
        ProfileRow(label: "Umur", value: "22 tahun")
        ProfileRow(label: "Gender", value: "Laki-laki")
    }
}
