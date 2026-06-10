//
//  TextExtension.swift
//  Ludwig App
//
//  Created by Vito Gallo on 25/05/23.
//

import SwiftUI

extension Text {
    
    // MARK: - SF PRO
    
    /// Gets a system font, fixed a size, applies a font weight and sets the color of the foreground.
    /// - Parameters:
    ///   - size: Size of the text.
    ///   - weight: Font weight of text.
    ///   - color: Color of the foreground text.
    /// - Returns: The text with the font, size, weight, and color applied.
    /// - Note: All parameters are optional. If you omit them, the system uses a default value for that parameter. The default value for the size is 20, for the weight is ``regular`` and for the color ``darkblue``.
    func customText(size: CGFloat = 20, weight: Font.Weight = .regular, color: Color = .darkBlue) -> Text{
        let dynamicSize = dynamicWidth(size)
        
        return self.font(.system(size: dynamicSize, weight: weight))
            .foregroundColor(color)
    }
    
    // MARK: size 23
    
    /// Gets a system font, fixed size at 23, applies a bold font weight and sets the color of the foreground.
    /// - Parameter color: Color of the foreground text.
    /// - Returns: The text with the font, size, weight, and color applied.
    /// - Note: The color parameter are optional. If you omit it, the system uses a default value for that parameter. The default value is ``darkblue``.
    func bold23(color: Color = .darkBlue) -> Text{
        self.font(.system(size: DynamicWidth.w23, weight: .bold))
            .foregroundColor(color)
    }
    
    // MARK: size 20
    
    /// Gets a system font, fixed size at 20, applies a bold font weight and sets the color of the foreground.
    /// - Parameter color: Color of the foreground text.
    /// - Returns: The text with the font, size, weight, and color applied.
    /// - Note: The color parameter are optional. If you omit it, the system uses a default value for that parameter. The default value is ``darkblue``.
    func bold20(color: Color = .darkBlue) -> Text{
        self.font(.system(size: DynamicWidth.w20, weight: .bold))
            .foregroundColor(color)
    }
    
    /// Gets a system font, fixed size at 20, applies a semibold font weight and sets the color of the foreground.
    /// - Parameter color: Color of the foreground text.
    /// - Returns: The text with the font, size, weight, and color applied.
    /// - Note: The color parameter are optional. If you omit it, the system uses a default value for that parameter. The default value is ``darkblue``.
    func semibold20(color: Color = .darkBlue) -> Text{
        self.font(.system(size: DynamicWidth.w20, weight: .semibold))
            .foregroundColor(color)
    }
    
    /// Gets a system font, fixed size at 20, applies a medium font weight and sets the color of the foreground.
    /// - Parameter color: Color of the foreground text.
    /// - Returns: The text with the font, size, weight, and color applied.
    /// - Note: The color parameter are optional. If you omit it, the system uses a default value for that parameter. The default value is ``darkblue``.
    func medium20(color: Color = .darkBlue) -> Text{
        self.font(.system(size: DynamicWidth.w20, weight: .medium))
            .foregroundColor(color)
    }
    
    /// Gets a system font, fixed size at 20, applies a regular font weight and sets the color of the foreground.
    /// - Parameter color: Color of the foreground text.
    /// - Returns: The text with the font, size, weight, and color applied.
    /// - Note: The color parameter are optional. If you omit it, the system uses a default value for that parameter. The default value is ``darkblue``.
    func regular20(color: Color = .darkBlue) -> Text{
        self.font(.system(size: DynamicWidth.w20, weight: .regular))
            .foregroundColor(color)
    }
    
    // MARK: size 18
    
    /// Gets a system font, fixed size at 18, applies a bold font weight and sets the color of the foreground.
    /// - Parameter color: Color of the foreground text.
    /// - Returns: The text with the font, size, weight, and color applied.
    /// - Note: The color parameter are optional. If you omit it, the system uses a default value for that parameter. The default value is ``darkblue``.
    func bold18(color: Color = .darkBlue) -> Text{
        self.font(.system(size: DynamicWidth.w18, weight: .bold))
            .foregroundColor(color)
    }
    
    // MARK: size 17
    
    /// Gets a system font, fixed size at 17, applies a bold font weight and sets the color of the foreground.
    /// - Parameter color: Color of the foreground text.
    /// - Returns: The text with the font, size, weight, and color applied.
    /// - Note: The color parameter are optional. If you omit it, the system uses a default value for that parameter. The default value is ``darkblue``.
    func bold17(color: Color = .darkBlue) -> Text{
        self.font(.system(size: DynamicWidth.w17, weight: .bold))
            .foregroundColor(color)
    }
    
    /// Gets a system font, fixed size at 17, applies a medium font weight and sets the color of the foreground.
    /// - Parameter color: Color of the foreground text.
    /// - Returns: The text with the font, size, weight, and color applied.
    /// - Note: The color parameter are optional. If you omit it, the system uses a default value for that parameter. The default value is ``darkblue``.
    func medium17(color: Color = .darkBlue) -> Text{
        self.font(.system(size: DynamicWidth.w17, weight: .medium))
            .foregroundColor(color)
    }
    
    // MARK: size 16
    
    /// Gets a system font, fixed size at 16, applies a bold font weight and sets the color of the foreground.
    /// - Parameter color: Color of the foreground text.
    /// - Returns: The text with the font, size, weight, and color applied.
    /// - Note: The color parameter are optional. If you omit it, the system uses a default value for that parameter. The default value is ``darkblue``.
    func bold16(color: Color = .darkBlue) -> Text{
        self.font(.system(size: DynamicWidth.w16, weight: .bold))
            .foregroundColor(color)
    }
    
    /// Gets a system font, fixed size at 16, applies a semibold font weight and sets the color of the foreground.
    /// - Parameter color: Color of the foreground text.
    /// - Returns: The text with the font, size, weight, and color applied.
    /// - Note: The color parameter are optional. If you omit it, the system uses a default value for that parameter. The default value is ``darkblue``.
    func semibold16(color: Color = .darkBlue) -> Text{
        self.font(.system(size: DynamicWidth.w16, weight: .semibold))
            .foregroundColor(color)
    }
    
    /// Gets a system font, fixed size at 16, applies a regular font weight and sets the color of the foreground.
    /// - Parameter color: Color of the foreground text.
    /// - Returns: The text with the font, size, weight, and color applied.
    /// - Note: The color parameter are optional. If you omit it, the system uses a default value for that parameter. The default value is ``darkblue``.
    func regular16(color: Color = .darkBlue) -> Text{
        self.font(.system(size: DynamicWidth.w16, weight: .regular))
            .foregroundColor(color)
    }
    
    /// Gets a system font, fixed size at 16, applies a light font weight and sets the color of the foreground.
    /// - Parameter color: Color of the foreground text.
    /// - Returns: The text with the font, size, weight, and color applied.
    /// - Note: The color parameter are optional. If you omit it, the system uses a default value for that parameter. The default value is ``darkblue``.
    func light16(color: Color = .darkBlue) -> Text{
        self.font(.system(size: DynamicWidth.w16, weight: .light))
            .foregroundColor(color)
    }
    
    // MARK: size 15
    
    /// Gets a system font, fixed size at 15, applies a semibold font weight and sets the color of the foreground.
    /// - Parameter color: Color of the foreground text.
    /// - Returns: The text with the font, size, weight, and color applied.
    /// - Note: The color parameter are optional. If you omit it, the system uses a default value for that parameter. The default value is ``darkblue``.
    func semibold15(color: Color = .darkBlue) -> Text{
        self.font(.system(size: DynamicWidth.w15, weight: .semibold))
            .foregroundColor(color)
    }
    
    // MARK: size 14
    
    /// Gets a system font, fixed size at 14, applies a medium font weight and sets the color of the foreground.
    /// - Parameter color: Color of the foreground text.
    /// - Returns: The text with the font, size, weight, and color applied.
    /// - Note: The color parameter are optional. If you omit it, the system uses a default value for that parameter. The default value is ``darkblue``.
    func medium14(color: Color = .darkBlue) -> Text{
        self.font(.system(size: DynamicWidth.w14, weight: .medium))
            .foregroundColor(color)
    }
    
    /// Gets a system font, fixed size at 14, applies a light font weight and sets the color of the foreground.
    /// - Parameter color: Color of the foreground text.
    /// - Returns: The text with the font, size, weight, and color applied.
    /// - Note: The color parameter are optional. If you omit it, the system uses a default value for that parameter. The default value is ``darkblue``.
    func light14(color: Color = .darkBlue) -> Text{
        self.font(.system(size: DynamicWidth.w14, weight: .light))
            .foregroundColor(color)
    }
    
    // MARK: size 12
    
    /// Gets a system font, fixed size at 12, applies a regular font weight and sets the color of the foreground.
    /// - Parameter color: Color of the foreground text.
    /// - Returns: The text with the font, size, weight, and color applied.
    /// - Note: The color parameter are optional. If you omit it, the system uses a default value for that parameter. The default value is ``darkblue``.
    func regular12(color: Color = .darkBlue) -> Text{
        self.font(.system(size: DynamicWidth.w12, weight: .regular))
            .foregroundColor(color)
    }
    
    // MARK: - SF COMPACT
    
    // MARK: size 20
    
    /// Gets a SFCompact font, fixed size at 20, applies a medium font weight and sets the color of the foreground.
    /// - Parameter color: Color of the foreground text.
    /// - Returns: The text with the font, size, weight, and color applied.
    /// - Note: The color parameter are optional. If you omit it, the system uses a default value for that parameter. The default value is ``darkblue``.
    func compactMedium20(color: Color = .darkBlue) -> Text{
        self.font(.custom("SFCompact-Medium", size: DynamicWidth.w20))
            .foregroundColor(color)
    }
    
    // MARK: size 16
    
    /// Gets a SFCompact font, fixed size at 16, applies a medium font weight and sets the color of the foreground.
    /// - Parameter color: Color of the foreground text.
    /// - Returns: The text with the font, size, weight, and color applied.
    /// - Note: The color parameter are optional. If you omit it, the system uses a default value for that parameter. The default value is ``darkblue``.
    func compactMedium16(color: Color = .darkBlue) -> Text{
        self.font(.custom("SFCompact-Medium", size: DynamicWidth.w16))
            .foregroundColor(color)
    }
    
    /// Gets a SFCompact font, fixed size at 16, applies a regular font weight and sets the color of the foreground.
    /// - Parameter color: Color of the foreground text.
    /// - Returns: The text with the font, size, weight, and color applied.
    /// - Note: The color parameter are optional. If you omit it, the system uses a default value for that parameter. The default value is ``darkblue``.
    func compactRegular16(color: Color = .darkBlue) -> Text{
        self.font(.custom("SFCompact-Regular", size: DynamicWidth.w16))
            .foregroundColor(color)
    }
}



/// Views created in order to show the typographic variants used within the app.
struct TextExtension_Previews: PreviewProvider {
    
    static var previews: some View {
        
        // SF PRO
        VStack(alignment: .leading, spacing: 40){
            
            // Size 23
            Text("SF PRO BOLD 23").bold23()
            
            // Size 20
            VStack(alignment: .leading, spacing: 10){
                Text("SF PRO BOLD 20").bold20()
                Text("SF PRO SEMIBOLD 20").semibold20()
                Text("SF PRO MEDIUM 20").medium20()
                Text("SF PRO REGULAR 20").regular20()
            }
            
            // Size 18
            Text("SF PRO BOLD 18").bold18()
            
            // Size 17
            VStack(alignment: .leading, spacing: 10){
                Text("SF PRO BOLD 17").bold17()
                Text("SF PRO MEDIUM 17").medium17()
            }
            
            // Size 16
            VStack(alignment: .leading, spacing: 10){
                Text("SF PRO BOLD 16").bold16()
                Text("SF PRO SEMIBOLD 16").semibold16()
                Text("SF PRO REGULAR 16").regular16()
                Text("SF PRO LIGHT 16").light16()
            }
            
            // Size 15
            Text("SF PRO SEMIBOLD 15").semibold15()
            
            // Size 14
            VStack(alignment: .leading, spacing: 10){
                Text("SF PRO MEDIUM 14").medium14()
                Text("SF PRO LIGHT 14").light14()
            }
            
            // Size 12
            Text("SF PRO REGULAR 12").regular12()
            
        }
        .padding()
        .preferredColorScheme(.light)
        .previewLayout(.sizeThatFits)
        .previewDisplayName("SF Pro")
        
        
        // SF COMPACT
        VStack(alignment: .leading, spacing: 40){
            // Size 20
            Text("SF COMPACT MEDIUM 20").compactMedium20()
            
            // Size 16
            VStack(alignment: .leading, spacing: 10){
                Text("SF COMPACT MEDIUM 16").compactMedium16()
                Text("SF COMPACT REGULAR 16").compactRegular16()
            }
            
        }
        .padding()
        .preferredColorScheme(.light)
        .previewLayout(.sizeThatFits)
        .previewDisplayName("SF Compact")
    }
}
