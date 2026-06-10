//
//  UnderlineSegmentedControl.swift
//  Ludwig App
//
//  Created by Vito Gallo on 30/05/23.
//

import SwiftUI

/// The distinctive element of the underlined style of ``SegmentedControlView``.
struct UnderlineSegmentedControl: View {
    
    /// Name of the component where Segmented Control is used (e.g. Main, Entities, Prompt).
    let component: String
    /// Width of the label.
    var labelWidth: CGFloat
    /// Color of the selected segment.
    let color: Color
    /// Index of the currently selected segment.
    @Binding var selection: Int
    
    var body: some View {
        
        let underlineHeight: CGFloat = component == "Prompt" ? DynamicHeight.h1_9: DynamicHeight.h4
        
        Spacer()
        
        Rectangle()
            .foregroundColor(color)
            .frame(width: labelWidth, height: underlineHeight)
            .animation(.easeInOut(duration: 0.3), value: selection)
        
    }
}


/// View created to show the distinctive element of the underline style of ``SegmentedControlView``.
struct UnderlineSegmentedControl_Previews: PreviewProvider {
    static var previews: some View {
        VStack{
            UnderlineSegmentedControl(component: "Main", labelWidth: 50, color: Color(red: 0.992, green: 0.753, blue: 0.42), selection: .constant(1))
        }
        .frame(maxHeight: 50)
        .padding()
        .background(.white)
        .previewLayout(.sizeThatFits)
    }
}
