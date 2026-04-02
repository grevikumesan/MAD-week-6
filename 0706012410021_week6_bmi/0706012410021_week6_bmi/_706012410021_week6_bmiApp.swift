//
//  _706012410021_week6_bmiApp.swift
//  0706012410021_week6_bmi
//
//  Created by student on 02/04/26.
//

import SwiftUI

@main
struct _706012410021_week6_bmiApp: App {
    
    @StateObject private var profileVM = ProfileViewModel()
    @StateObject private var logbookVM = LogbookViewModel()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(profileVM)
                .environmentObject(logbookVM)
        }
    }
}
