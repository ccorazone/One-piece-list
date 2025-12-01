//
//  Characters.swift
//  OnePieceList
//
//  Created by Мади Темешев on 29.11.2025.
//

import Foundation
import SwiftyJSON

struct Characters {
    var name: String
    var size: String
    var age: String
    var bounty: String
    var crewName: String?
    var fruitName: String?
    var fruitImage: String?
    
    
    init(json: JSON) {
        
        name = Characters.clean(json["name"].string)
        size = Characters.clean(json["size"].string)
        age = Characters.clean(json["age"].string)
        bounty = Characters.clean(json["bounty"].string)
        crewName = json["crew"]["roman_name"].string
        fruitName = json["fruit"]["roman_name"].string
        fruitImage = json["fruit"]["filename"].string
        
    }
    
    static func clean(_ value: String?) -> String {
            if let v = value, !v.isEmpty {
                return v
            } else {
                return "Unknown"
            }
        }
}

