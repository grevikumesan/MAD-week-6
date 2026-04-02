//
//  LogbookEntry.swift
//  0706012410021_week6_bmi
//
//  Created by student on 02/04/26.
//

import Foundation

struct LogbookEntry: Identifiable, Codable {
    var id:         UUID    = UUID()
    var foodName:   String
    var calories:   Int
    var date:       Date
    var imageData:  Data?
}
