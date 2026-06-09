//
//  Item.swift
//  DnDHelper
//
//  Created by Gianluca Annina on 09/06/26.
//

import Foundation
import SwiftData

@Model
final class Item {
    var timestamp: Date
    
    init(timestamp: Date) {
        self.timestamp = timestamp
    }
}
