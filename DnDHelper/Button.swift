//
//  Button.swift
//  Ludwig App
//
//  Created by Vito Gallo on 27/05/23.
//

import SwiftUI

// MARK: - PLAIN

/// A button style that applies a flat style to the button. It also applies a visual effect to indicate the pressed, active, or enabled state of the button.
/// - Note: The color parameter are optional. If you omit it, the system uses a default value for that parameter. The default value is ``orange``.
struct PlainButton: ButtonStyle {
    /// A Boolean value that indicates whether the view associated with this environment allows user interaction.
    @Environment(\.isEnabled) var isEnabled: Bool
    
    /// Color of the button.
    var color: Color = .orange
    /// Width of the button.
    var width: CGFloat
    
    func makeBody(configuration: Configuration) -> some View {
        let dynamicWidth = dynamicWidth(width)
        
        configuration.label
            .customText(size: 20, weight: color == .orange ? .bold : .medium, color: isEnabled ? .white : .grey1)
            .frame(width: dynamicWidth, height: DynamicHeight.h46)
            .background{
                Capsule()
                    .fill(isEnabled ? color : .grey2)
            }
            .opacity(configuration.isPressed ? 0.7 : 1)
            .contentShape(Capsule())
    }
}

// MARK: - OUTLINE

/// A button style that applies an outline style to the button. It also applies a visual effect to indicate the pressed state.
/// - Note: The color parameter are optional. If you omit it, the system uses a default value for that parameter. The default value is ``darkBlue``.
struct OutlineButton: ButtonStyle {
    /// Color of the button.
    var color: Color = .darkBlue
    /// Width of the button.
    var width: CGFloat
    
    func makeBody(configuration: Configuration) -> some View {
        let dynamicWidth = dynamicWidth(width)
        
        configuration.label
            .medium20(color: color)
            .frame(width: dynamicWidth, height: DynamicHeight.h46)
            .background{
                Capsule()
                    .stroke(color, lineWidth: DynamicWidth.w2)
            }
            .opacity(configuration.isPressed ? 0.7 : 1)
            .contentShape(Capsule())
    }
}

// MARK: - CIRCLE

/// A button style that applies a rounded flat style to the button. It also applies a visual effect to indicate the pressed, active, or enabled state of the button.
/// - Note: All parameters are optional. If you omit them, the system uses a default value for that parameter. The default value for the width is 24, for the font size is 12 and for the color ``orange``.
struct CircleButton: ButtonStyle {
    /// A Boolean value that indicates whether the view associated with this environment allows user interaction.
    @Environment(\.isEnabled) var isEnabled: Bool
    
    /// Color of the button.
    var color: Color = .orange
    /// Width of the button.
    var width: CGFloat = 24
    /// Font size of the button.
    var fontSize: CGFloat = 12
    
    func makeBody(configuration: Configuration) -> some View {
        let dynamicSize = CGSize(width: dynamicWidth(width), height: dynamicHeight(width))
        
        configuration.label
            .customText(size: fontSize, weight: .semibold, color: .white)
            .frame(width: dynamicSize.width, height: dynamicSize.height)
            .background{
                Circle()
                    .fill(isEnabled ? color : .grey2)
            }
            .opacity(configuration.isPressed ? 0.7 : 1)
            .contentShape(Rectangle())
    }
}

// MARK: - ICON

/// A button style that applies a style to the button composed of a single SF Symbols. It also applies a visual effect to indicate the pressed, active, or enabled state of the button.
/// - Note: All parameters are optional. If you omit them, the system uses a default value for that parameter. The default value for the font size is 24, for the font weight is semibold  and for the color ``orange``.
struct IconButton: ButtonStyle {
    /// A Boolean value that indicates whether the view associated with this environment allows user interaction.
    @Environment(\.isEnabled) var isEnabled: Bool
    
    /// Color of the font.
    var color: Color = .orange
    /// Font size of the button.
    var fontSize: CGFloat = 24
    /// Font weight of the button.
    var fontWeight: Font.Weight = .semibold
    
    func makeBody(configuration: Configuration) -> some View {
        
        configuration.label
            .customText(size: fontSize, weight: fontWeight, color: isEnabled ? color : .grey2)
            .opacity(configuration.isPressed ? 0.7 : 1)
            .contentShape(Rectangle())
    }
}

// MARK: - DELETE

/// This button style applies a two-state style to the button for destructive actions: the first is a rounded flat style, while the second is a capsule style containing a label. It also applies a visual effect to indicate the pressed, active, or enabled state of the button.
struct DeleteButton: ButtonStyle {
    /// A Boolean value that indicates whether the view associated with this environment allows user interaction.
    @Environment(\.isEnabled) var isEnabled: Bool
    
    /// A Boolean value indicating that the button is in its extended form, second state.
    let isExpanded: Bool
    /// Color of the button.
    let color: Color = .red

    func makeBody(configuration: Configuration) -> some View {
        
        configuration.label
            .customText(size: isExpanded ? 16 : 14, color: .white)
            .frame(width: isExpanded ? DynamicWidth.w97 : DynamicWidth.w25, height: isExpanded ? DynamicHeight.h27 : DynamicHeight.h25)
            .background{
                Capsule()
                    .fill(isEnabled ? color : .grey2)
            }
            .opacity(configuration.isPressed ? 0.7 : 1)
            .contentShape(Rectangle())
    }
}

// MARK: - WITHOUT OPTICAL FEEDBACK

/// A button style that doesn't apply a style to the button, but removes the system visual effect to indicate the pressed state.
struct ButtonWithoutOpticalFeedback: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .opacity(1)
    }
}


/// Views created to show different button styles and their application within the app.
/// - Note: The red color has been entered using RGB, instead of with the created extension, because the preview gives an error when using the overwritten system colors.
struct Button_Previews: PreviewProvider {
    static var previews: some View {
        
        // BUTTON
        VStack(spacing: 20){
            
            // MAIN ACTIONS
            Button(action: {}){
                HStack(spacing: DynamicWidth.w10){
                    Image(systemName: "plus")
                    Text("Button")
                    Image(systemName: "plus")
                }
            }.buttonStyle(PlainButton(width: 163))
            
            // DISABLED ACTIONS
            Button(action: {}){
                HStack(spacing: DynamicWidth.w10){
                    Image(systemName: "plus")
                    Text("Button")
                    Image(systemName: "plus")
                }
            }.buttonStyle(PlainButton(width: 163))
                .disabled(true)
            
            // MAIN MODIFY FUNCTIONS
            Button(action: {}){
                HStack(spacing: DynamicWidth.w10){
                    Image(systemName: "plus")
                    Text("Button")
                    Image(systemName: "plus")
                }
            }.buttonStyle(PlainButton(color: .darkBlue, width: 163))
            
            // MAIN PRINT ACTION
            Button(action: {}){
                HStack(spacing: DynamicWidth.w10){
                    Image(systemName: "plus")
                    Text("Button")
                    Image(systemName: "plus")
                }
            }.buttonStyle(PlainButton(color: .lightBlue, width: 163))
            
            // MAIN DESTRUCTIVE - POTENTIAL ERRORS
            Button(action: {}){
                HStack(spacing: DynamicWidth.w10){
                    Image(systemName: "plus")
                    Text("Button")
                    Image(systemName: "plus")
                }
            }.buttonStyle(PlainButton(color: Color(red: 0.9, green: 0.315, blue: 0.315), width: 163))
            
            // SECONDARY ACTIONS
            Button(action: {}){
                HStack(spacing: DynamicWidth.w10){
                    Image(systemName: "plus")
                    Text("Button")
                    Image(systemName: "plus")
                }
            }.buttonStyle(OutlineButton(width: 163))

            // SECONDARY PRINT FUNCTIONS
            Button(action: {}){
                HStack(spacing: DynamicWidth.w10){
                    Image(systemName: "plus")
                    Text("Button")
                    Image(systemName: "plus")
                }
            }.buttonStyle(OutlineButton(color: .lightBlue, width: 163))

            // SECONDARY DESTRUCTIVE
            Button(action: {}){
                HStack(spacing: DynamicWidth.w10){
                    Image(systemName: "plus")
                    Text("Button")
                    Image(systemName: "plus")
                }
            }.buttonStyle(OutlineButton(color: Color(red: 0.9, green: 0.315, blue: 0.315), width: 163))
         
        }
        .padding()
        .preferredColorScheme(.light)
        .previewLayout(.sizeThatFits)
        .previewDisplayName("Button")
        
        
        VStack{
            Button(action: {}){
                Image(systemName: "plus")
            }.buttonStyle(CircleButton(width: 48, fontSize: 24))
        }
        .padding()
        .preferredColorScheme(.light)
        .previewLayout(.sizeThatFits)
        .previewDisplayName("Plus")
        
        
        // CHECKMARK
        VStack(spacing: 20){
            // DEFAULT
            Button(action: {}){
                Image(systemName: "checkmark.circle.fill")
            }.buttonStyle(IconButton(fontSize: 25))
            
            Button(action: {}){
                Image(systemName: "circle.fill")
            }.buttonStyle(IconButton(fontSize: 25))
            
            Button(action: {}){
                Image(systemName: "circle")
            }.buttonStyle(IconButton(fontSize: 25))
            
            // DISABLED
            Button(action: {}){
                Image(systemName: "checkmark.circle.fill")
            }.buttonStyle(IconButton(fontSize: 25))
                .disabled(true)
            
            Button(action: {}){
                Image(systemName: "circle.fill")
            }.buttonStyle(IconButton(fontSize: 25))
                .disabled(true)
            
            
            Button(action: {}){
                Image(systemName: "circle")
            }.buttonStyle(IconButton(fontSize: 25))
                .disabled(true)
            
            
            // ERROR
            Button(action: {}){
                Image(systemName: "checkmark.circle.fill")
            }.buttonStyle(IconButton(color: Color(red: 0.9, green: 0.315, blue: 0.315), fontSize: 25))
            
            Button(action: {}){
                Image(systemName: "circle")
            }.buttonStyle(IconButton(color: Color(red: 0.9, green: 0.315, blue: 0.315), fontSize: 25))
        }
        .padding()
        .preferredColorScheme(.light)
        .previewLayout(.sizeThatFits)
        .previewDisplayName("Checkmark")
        
        
        // CHEVRON
        VStack(spacing: 20){
            // DEFAULT
            Button(action: {}){
                Image(systemName: "chevron.right.circle.fill")
            }.buttonStyle(IconButton())
            
            Button(action: {}){
                Image(systemName: "chevron.left.circle.fill")
            }.buttonStyle(IconButton())
            
            // DISABLED
            Button(action: {}){
                Image(systemName: "chevron.right.circle.fill")
            }.buttonStyle(IconButton())
                .disabled(true)
            
            
            Button(action: {}){
                Image(systemName: "chevron.left.circle.fill")
            }.buttonStyle(IconButton())
                .disabled(true)
            
            // ERROR
            Button(action: {}){
                Image(systemName: "chevron.right.circle.fill")
            }.buttonStyle(IconButton(color: Color(red: 0.9, green: 0.315, blue: 0.315)))
            
            Button(action: {}){
                Image(systemName: "chevron.left.circle.fill")
            }.buttonStyle(IconButton(color: Color(red: 0.9, green: 0.315, blue: 0.315)))
        }
        .padding()
        .preferredColorScheme(.light)
        .previewLayout(.sizeThatFits)
        .previewDisplayName("Chevron")
        
        // DELETE
        VStack(alignment: .trailing, spacing: 20){
            Button(action: {}){
                Image(systemName: "trash.fill")
            }.buttonStyle(DeleteButton(isExpanded: false))
            
            Button(action: {}){
                Text("Elimina")
            }.buttonStyle(DeleteButton(isExpanded: true))
        }
        .padding()
        .preferredColorScheme(.light)
        .previewLayout(.sizeThatFits)
        .previewDisplayName("Delete")
    }
}
