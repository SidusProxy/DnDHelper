//
//  CapsuleSegmentedControl.swift
//  Ludwig App
//
//  Created by Vito Gallo on 30/05/23.
//

import SwiftUI

/// The distinctive element of the capsule style of ``SegmentedControlView``.
struct CapsuleSegmentedControl: View {
    /// Width of the label.
    var labelWidth: CGFloat
    /// Color of the selected segment.
    let color: Color
    /// Index of the currently selected segment.
    @Binding var selection: Int
    
    var body: some View {
        
        let capsuleWidth = labelWidth + DynamicWidth.w70
        
        Capsule()
            .fill(color)
            .frame(maxWidth: capsuleWidth, maxHeight: .infinity)
            .animation(.easeInOut(duration: 0.3), value: selection)
            .padding(.horizontal, DynamicWidth.w6)
            .padding(.vertical, DynamicHeight.h4)
    }
}

/// View created to show the distinctive element of the capsule style of ``SegmentedControlView``.
struct CapsuleSegmentedControl_Previews: PreviewProvider {
    static var previews: some View {
        VStack{
            CapsuleSegmentedControl(labelWidth: 50, color: Color(red: 0.992, green: 0.753, blue: 0.42), selection: .constant(1))
        }
        .frame(maxHeight: 50)
        .padding()
        .background(.white)
        .previewLayout(.sizeThatFits)
    }
}
