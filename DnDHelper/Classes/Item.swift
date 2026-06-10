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
    var name: String
    var quantityNumerical: Int
    var quantityWeight: String
    var itemDescription: String?
    var link: String?
    var type:ItemTypeEnumeration
    var equippedBy: [String]
    var equipmentType:EquipmentTypeEnumeration?
    
    
    init(name: String, quantityNumerical:Int,quantityWeight:String, itemDescription:String, link:String, type:ItemTypeEnumeration,equippedBy:[String], equipmentType:EquipmentTypeEnumeration? = nil) {
        self.name = name
        self.quantityNumerical = quantityNumerical
        self.quantityWeight = quantityWeight
        self.itemDescription = itemDescription
        self.link = link
        self.type = type
        self.equippedBy = equippedBy
        self.equipmentType = equipmentType
        
    }
   
}
