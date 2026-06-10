//
//  TextSegmentedControl.swift
//  Ludwig App
//
//  Created by Vito Gallo on 31/05/23.
//

import SwiftUI

/// The label contained within the ``SegmentedControlView``.
struct TextSegmentedControl: View {
    /// Name of the component where Segmented Control is used (e.g. Main, Entities, Prompt).
    let component: String
    /// Label contained within the segments.
    let label: String
    /// A Boolean variable indicating that the segment is selected.
    var isSelected: Bool
    
    
    var body: some View {
        if component == "Main" {
            
            // MARK: MAIN
            
            HStack(spacing: DynamicWidth.w8){
                
                Image(systemName: label == "Calendario" ? "calendar" : "gearshape.fill")
                    .medium20(color: isSelected ? Color.orange : .grey3)
                
                Text(label)
                    .customText(size: 20 ,weight: isSelected ? .medium : .light, color: isSelected ? Color.orange : .grey3)
            }
            
        } else if component == "Entities" {
            
            // MARK: ENTITIES
            
            Text(label)
                .customText(size: 20 ,weight: isSelected ? .bold : .regular, color: isSelected ? .black : .grey3)
            
        } else if component == "Prompt" {
            
            // MARK: PROMPT
            
            Text(label)
                .customText(size: 20 ,weight: isSelected ? .bold : .medium, color: isSelected ? .darkBlue : .grey2)
                .padding(.bottom, DynamicHeight.h3_75)
            
        } else {
            
            // MARK: CAPSULE
            
            Text(label)
                .customText(size: 17 ,weight: isSelected ? .bold : .medium, color: isSelected ? .white : .grey2)
            
        }
        
    }
}

/// View created to show the label of the ``SegmentedControlView``.
struct TextSegmentedControl_Previews: PreviewProvider {
    static var previews: some View {
        VStack{
            TextSegmentedControl(component: "Main", label: "Calendario", isSelected: true)
        }
        .padding()
        .background(.white)
        .previewLayout(.sizeThatFits)
    }
}
