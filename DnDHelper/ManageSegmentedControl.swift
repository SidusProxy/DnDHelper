//
//  ManageSegmentedControl.swift
//  Ludwig App
//
//  Created by Vito Gallo on 31/05/23.
//

import SwiftUI

/// The calendar segmented control that handles navigation between ``DataView`` e ``UnavailabilityView``.
struct ManageSegmentedControl: View {
    @EnvironmentObject var settings: Settings
    
    /// Index of the currently selected segment.
    @Binding var selection: Int
    /// Color of the selected segment.
    let color: Color = .orange
    
    var body: some View {
        HStack{
            SegmentedControlView(component: "Manage", labels: ["Dati", "Disponibilità"], selection: $selection, isUnderline: false, color: color)
                .disabled(settings.isEditing)
                .onTapGesture {
                    if settings.isEditing{
                        settings.editingSomething = true
                        playAlertSystemSound()
                    }
                }
        }
        .frame(width: DynamicWidth.w292, height: DynamicHeight.h46)
        .background(
            RoundedRectangle(cornerRadius: DynamicWidth.w50)
                .borderedStyle(color: .background)
        )
        
    }
}

/// View created to show the Manage Segmented Control.
struct ManageSegmentedControl_Previews: PreviewProvider {
    static var previews: some View {
        VStack{
            ManageSegmentedControl(selection: .constant(0))
                .environmentObject(Settings())
        }
        .padding()
        .previewLayout(.sizeThatFits)
    }
}
