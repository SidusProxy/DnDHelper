//
//  CustomTextEditor.swift
//  Ludwig App
//
//  Created by Vito Gallo on 29/11/22.
//

import SwiftUI

/// A Text Editor with a pre-set placeholder
struct CustomTextEditor: View {
    @FocusState private var isFocused: Bool

    ///Placeholder of the Text Editor
    @State var placeholder: String = "Aggiungi nota..."
    ///Event notes
    @Binding var note: String
    var enabled: Bool
    var isManage: Bool = false
    
    let zstackPadding = dynamicWidth(10)
    let zstackFrameWidth = dynamicWidth(296)
    let zstackFrameHeight = dynamicHeight(130)
    let zstackRoundedCornersRadius = dynamicWidth(5)
    var body: some View {
        
        ZStack{
            
            // Text Editor with Placeholder
            TextEditor(text: $placeholder)
                .disabled(true)
                .modifier(Regular20(color: .grey2))
            
            // Text Editor (hidden when the note is empty)
            TextEditor(text: $note)
                .modifier(Regular20(color: enabled ? .black : .grey2))
                .multilineTextAlignment(.leading)
                .opacity(note == "" ? 0.7 : 1)
                .disabled(!enabled)
                .focused($isFocused)
            
        }
        .padding(zstackPadding)
        .frame(width: zstackFrameWidth, height: zstackFrameHeight)
        .roundedCorners(radius: zstackRoundedCornersRadius, corners: .allCorners, strokeColor: !isManage ? .darkBlue : enabled ? .orange : .grey2)
        .onChange(of: enabled) { enabled in
            isFocused = enabled
        }
        .disabled(!enabled)
        .contentShape(Rectangle())
        .onTapGesture {
            playAlertSystemSound()
        }
    }
}

//struct CustomTextEditor_Previews: PreviewProvider {
//    static var previews: some View {
//        CustomTextEditor()
//    }
//}
