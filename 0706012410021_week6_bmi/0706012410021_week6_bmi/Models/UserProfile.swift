//
//  UserProfile.swift
//  0706012410021_week6_bmi
//
//  Created by student on 02/04/26.
//

import Foundation

struct UserProfile: Codable {
    var name:       String
    var age:        Int
    var gender:     Gender
    var weight:     Double
    var weightUnit: WeightUnit
    var height:     Double
    var heightUnit: HeightUnit
    
    init(
        name:       String      = "",
        age:        Int         = 0,
        gender:     Gender      = .male,
        weight:     Double      = 0,
        weightUnit: WeightUnit  = .kg,
        height:     Double      = 0,
        heightUnit: HeightUnit  = .cm
    ) {
        self.name       = name
        self.age        = age
        self.gender     = gender
        self.weight     = weight
        self.weightUnit = weightUnit
        self.height     = height
        self.heightUnit = heightUnit
    }
    
    var weightInKg: Double {
        weightUnit.toKg(weight)
    }
    
    var heightInCm: Double {
        heightUnit.toCm(height)
    }
    
    var bmi: Double {
        let heightM = heightInCm / 100
        guard heightM > 0 else { return 0 }
        return weightInKg / (heightM * heightM)
    }
    
    var bmiCategory: BMICategory {
        BMICategory.from(bmi: bmi)
    }
    
    var bmr: Double {
        let base = (10 * weightInKg) + (6.25 * heightInCm) - (5 * Double(age))
        return gender == .male ? base + 5 : base - 161
    }
    
    var isEmpty: Bool {
        name.isEmpty
    }
}

