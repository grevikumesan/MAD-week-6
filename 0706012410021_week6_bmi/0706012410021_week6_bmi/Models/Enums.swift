//
//  Enums.swift
//  0706012410021_week6_bmi
//
//  Created by student on 02/04/26.
//

import Foundation

enum Gender: String, CaseIterable, Identifiable, Codable {
    case male   = "Laki-laki"
    case female = "Perempuan"
    
    var id: String { rawValue }
}

enum WeightUnit: String, CaseIterable, Identifiable, Codable {
    case kg     = "kg"
    case lbs    = "lbs"
    
    var id: String { rawValue }
    
    func toKg(_ value: Double) -> Double {
        switch self {
        case .kg:   return value
        case .lbs:  return value * 0.453592
        }
    }
}

enum HeightUnit: String, CaseIterable, Identifiable, Codable {
    case cm     = "cm"
    case m      = "m"
    case inches = "in"
    
    var id: String { rawValue }
    
    func toCm(_ value: Double) -> Double {
        switch self {
        case .cm:       return value
        case .m:        return value * 100
        case .inches:   return value * 2.54
        }
    }
}

enum BMICategory: String {
    case underweight    = "Berat Badan Kurang"
    case normal         = "Berat Badan Normal"
    case overweight     = "Kelebihan Berat Badan"
    case veryOverweight = "Obesitas"
    
    static func from(bmi: Double) -> BMICategory {
        switch bmi {
        case ..<18.5:   return .underweight
        case 18.5..<25: return .normal
        case 25..<30:   return .overweight
        default:        return .veryOverweight
        }
    }
}
