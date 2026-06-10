//
//  EntitiesSegmentedControl.swift
//  Ludwig App
//
//  Created by Vito Gallo on 31/05/23.
//

import SwiftUI

/// The entities segmented control that handles navigation between the three points of view: Patients, Operators and Calendar.
struct EntitiesSegmentedControl: View {
    @EnvironmentObject var settings: Settings
    
    /// Index of the currently selected segment.
    @Binding var selection: Int
    /// Color of the selected segment.
    var color: Color = .orange
    
    var body: some View {
        
        HStack{
            SegmentedControlView(component: "Entities", labels: ["Pazienti", "Operatori", "Luoghi"], selection: $selection, isUnderline: true, color: color)
                .padding(.horizontal, DynamicWidth.w36)
                .onChange(of: selection){_ in
                    if selection == 0{
                        select(.patients)
                    } else if selection == 1{
                        select(.operators)
                    } else{
                        select(.activities)
                    }
                }
        }
        .frame(width: DynamicWidth.w400, height: DynamicHeight.h65)
        .background(
            RoundedRectangle(cornerRadius: DynamicWidth.w84)
                .borderedStyle()
        )
        .disabled(settings.isEditing)
    }
    
    /// <#Description#>
    /// - Parameter scope: <#scope description#>
    func select(_ scope: Scope){
        if (settings.isEditing && settings.isEventCreationHidden) || settings.multiselectionMode{
            
            playAlertSystemSound()
            
            if settings.isEditing && settings.isEventCreationHidden{
                settings.editingSomething = true
            }
            
        } else {
            // Changing Scope
            settings.scope = scope
        }
    }
    
    
}

/// View created to show the Entities Segmented Control.
struct EntitiesSegmentedControl_Previews: PreviewProvider {
    static var previews: some View {
        VStack{
            EntitiesSegmentedControl(selection: .constant(0))
        }
        .frame(height: 50)
        .padding()
        .previewLayout(.sizeThatFits)
    }
}
