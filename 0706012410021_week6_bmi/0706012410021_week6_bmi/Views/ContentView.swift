//
//  ContentView.swift
//  0706012410021_week6_bmi
//
//  Created by student on 02/04/26.
//

import SwiftUI

struct ContentView: View {
    
    @EnvironmentObject private var profileVM: ProfileViewModel
    
    var body: some View {
        TabView {
            LogbookView()
                .tabItem {
                    Label("Logbook", systemImage: "book.fill")
                }
            
            ProfileView()
                .tabItem {
                    Label("Profile", systemImage: "person.fill")
                }
        }
        .preferredColorScheme(profileVM.isDarkMode ? .dark : .light)
    }
}

#Preview {
    ContentView()
        .environmentObject(ProfileViewModel())
        .environmentObject(LogbookViewModel())
}
