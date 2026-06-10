//
//  CustomTextFieldStyle.swift
//  Ludwig App
//
//  Created by Alessandro Alberti on 13/12/21.
//

import SwiftUI

///A custom style used throughout the App. It also provides a disabled state
struct CustomTextField: TextFieldStyle {
    @Environment(\.isEnabled) private var isEnabled
    var error:Bool
    
    let horizontalPadding = dynamicWidth(16)
    let roundedRectangleCornerRadius = dynamicWidth(5)
    let roundedRectangleFrameWidth = dynamicWidth(296)
    let roundedRectangleFrameHeight = dynamicHeight(40)
    func _body(configuration: TextField<Self._Label>) -> some View {
        configuration
            .foregroundColor(isEnabled ? .black : Color.grey2)
            .padding(.horizontal, horizontalPadding)
            .background(
                RoundedRectangle(cornerRadius: roundedRectangleCornerRadius)
                    .stroke(isEnabled ? (error ? .red : .orange) : .grey2, lineWidth: 1)
                    .background(isEnabled ? .clear : .background)
                    .frame(width: roundedRectangleFrameWidth, height: roundedRectangleFrameHeight, alignment: .leading)
            )
            .textFieldStyle(.plain)
    }
}




//struct CustomTextFieldStyle_Previews: PreviewProvider {
//    @State static var text = "Test"
//    static var previews: some View {
//        Group {
//            TextField("", text: $text)
//                .textFieldStyle(CustomTextField())
//            TextField("", text: $text)
//                .textFieldStyle(CustomTextField())
//                .disabled(true)
//        }
//        .padding()
//        .previewLayout(.sizeThatFits)
//    }
//}
