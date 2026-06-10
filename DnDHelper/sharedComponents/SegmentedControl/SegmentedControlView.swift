//
//  SegmentedControlView.swift
//  Ludwig App
//
//  Created by Vito Gallo on 30/05/23.
//

import SwiftUI

/// A horizontal control that consists of multiple segments, each segment functioning as a discrete button. It can have two styles, underline or capsule, and presents a scrolling animation to indicate the selected segment.
/// - Note: It can contain no more than three segments.
struct SegmentedControlView: View {
    
    /// Name of the component where Segmented Control is used (e.g. Main, Entities, Prompt).
    let component: String
    /// Array of labels contained within the segments.
    let labels: [String]
    /// Index of the currently selected segment.
    @Binding var selection: Int
    /// A Boolean variable indicating that the style is underlined.
    let isUnderline: Bool
    /// Color of the selected segment.
    var color: Color
    
    /// Array containing the dimensions of each label.
    @State var labelsSizes: [CGSize] = []
    
    init(
        component: String,
        labels: [String],
        selection: Binding<Int>,
        isUnderline: Bool,
        color: Color
    ) {
        self.component = component
        self._selection = selection
        self.labels = labels
        _labelsSizes = State(initialValue: [CGSize](repeating: .zero, count: labels.count))
        self.isUnderline = isUnderline
        self.color = color
    }
    
    
    var body: some View {
        ZStack {
            
            // MARK: STYLE
            VStack{
                if isUnderline{
                    UnderlineSegmentedControl(component: component, labelWidth: labelsSizes[selection].width, color: color, selection: $selection)
                }else{
                    CapsuleSegmentedControl(labelWidth: labelsSizes[selection].width, color: color, selection: $selection)
                }
            }.frame(maxWidth: .infinity, alignment: setAlignment(segmentIndex: selection))
            
            
            // MARK: LABELS
            ForEach(0 ..< labels.count, id: \.self) { index in
                
                let isSelected = self.selection == index
                
                HStack {
                    TextSegmentedControl(component: component, label: labels[index], isSelected: isSelected)
                        .modifier(SizeModifier())
                        .onPreferenceChange(SizePreferenceKey.self) {
                            labelsSizes[index] = $0
                        }
                        .frame(maxHeight: .infinity)
                        .contentShape(Rectangle())
                        .onTapGesture {
                            selection = index
                        }
                }
                .padding(.horizontal, isUnderline ? 0 : DynamicWidth.w40)
                .frame(maxWidth: .infinity, alignment: setAlignment(segmentIndex: index))
            }
            
        }.frame(maxWidth: .infinity)
    }
    
    /// This function sets the alignment of the elements that make up the segments.
    /// - Parameter segmentIndex: Index of the segment. Must be a number between 0 and 2.
    /// - Returns: The alignment of the segment within the Segmented Control.
    func setAlignment(segmentIndex: Int) -> Alignment{
        if segmentIndex == 0{
            return .leading
        } else if segmentIndex == (labels.count - 1){
            return .trailing
        }else{
            return .center
        }
    }
}


/// Views created to show different segmented control styles.
/// - Note: The orange color has been entered using RGB, instead of with the created extension, because the preview gives an error when using the overwritten system colors.
struct SegmentedControlView_Previews: PreviewProvider {
    static var previews: some View {
        
        // UNDERLINE
        VStack{
            SegmentedControlView(component: "Entities", labels: ["Pazienti", "Operatori", "Luoghi"], selection: .constant(0), isUnderline: true, color: Color(red: 0.992, green: 0.753, blue: 0.42))
        }
        .frame(width: dynamicWidth(328), height: dynamicHeight(65))
        .padding()
        .background(.white)
        .previewLayout(.sizeThatFits)
        .previewDisplayName("Underline")
        
        // CAPSULE
        VStack{
            SegmentedControlView(component: "Capsule", labels: ["Giorno", "Settimana"], selection: .constant(0), isUnderline: false, color: Color(red: 0.992, green: 0.753, blue: 0.42))
        }
        .frame(width: dynamicWidth(292), height: dynamicHeight(46))
        .padding()
        .background(.white)
        .previewLayout(.sizeThatFits)
        .previewDisplayName("Capsule")
    }
}
