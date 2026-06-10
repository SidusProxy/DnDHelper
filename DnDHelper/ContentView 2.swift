//
//  ContentView.swift
//  DnDHelper
//
//  Created by Gianluca Annina on 09/06/26.
//

import SwiftUI
import SwiftData

struct ContentView2: View {
    @Environment(\.modelContext) private var modelContext
    @Query private var items: [Item]
    
    let vstackSpacing = dynamicHeight(20)
    let vstackPaddingHorizontal = dynamicWidth(16)
    let vstackPaddingBottom = dynamicHeight(25)
    
    
    var body: some View {
        VStack(alignment: .leading, spacing: vstackSpacing) {
            
            EntitiesSegmentedControl(selection: $entitySelected)
            
        }
        .padding(.horizontal, vstackPaddingHorizontal)
        .padding(.bottom, vstackPaddingBottom)
        
        
    }}

#Preview {
    ContentView()
        .modelContainer(for: Item.self, inMemory: true)
}
