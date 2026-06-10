//
//  Item.swift
//  DnDHelper
//
//  Created by Gianluca Annina on 09/06/26.
//

import Foundation
import SwiftData

@Model
final class Character {
    var name: String
    
    init(name: String) {
        self.name = name
    }
}
