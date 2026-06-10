//
//  TextViewExtension.swift
//  Ludwig App
//
//  Created by Vito Gallo on 26/05/23.
//

import SwiftUI

extension View{
    
    // MARK: - SF PRO
    
    /// Set a system font, fixed a size, applies a font weight and sets the color of the foreground at elements displayed by this view.
    /// - Parameters:
    ///   - size: Size of text.
    ///   - weight: Font weight of text.
    ///   - color: Color of the foreground text.
    /// - Returns: The elements displayed by this view with the font, size, weight, and color applied.
    /// - Note: All parameters are optional. If you omit them, the system uses a default value for that parameter. The default value for the size is 20, for the weight is ``regular`` and for the color ``darkblue``.
    func customText(size: CGFloat = 20, weight: Font.Weight = .regular, color: Color = .darkBlue) -> some View{
        modifier(CustomText(size: size, weight: weight, color: color))
    }
    
    // MARK: size 23
    
    /// Set a system font, fixed size at 23, applies a bold font weight and sets the color of the foreground at elements displayed by this view.
    /// - Parameter color: Color of the foreground text.
    /// - Returns: The elements displayed by this view with the font, size, weight, and color applied.
    /// - Note: The color parameter are optional. If you omit it, the system uses a default value for that parameter. The default value is ``darkblue``.
    func bold23(color: Color = .darkBlue) -> some View{
        modifier(Bold23(color: color))
    }
    
    // MARK: size 20
    
    /// Set a system font, fixed size at 20, applies a bold font weight and sets the color of the foreground at elements displayed by this view.
    /// - Parameter color: Color of the foreground text.
    /// - Returns: The elements displayed by this view with the font, size, weight, and color applied.
    /// - Note: The color parameter are optional. If you omit it, the system uses a default value for that parameter. The default value is ``darkblue``.
    func bold20(color: Color = .darkBlue) -> some View{
        modifier(Bold20(color: color))
    }
    
    /// Set a system font, fixed size at 20, applies a semibold font weight and sets the color of the foreground at elements displayed by this view.
    /// - Parameter color: Color of the foreground text.
    /// - Returns: The elements displayed by this view with the font, size, weight, and color applied.
    /// - Note: The color parameter are optional. If you omit it, the system uses a default value for that parameter. The default value is ``darkblue``.
    func semibold20(color: Color = .darkBlue) -> some View{
        modifier(Semibold20(color: color))
    }
    
    /// Set a system font, fixed size at 20, applies a medium font weight and sets the color of the foreground at elements displayed by this view.
    /// - Parameter color: Color of the foreground text.
    /// - Returns: The elements displayed by this view with the font, size, weight, and color applied.
    /// - Note: The color parameter are optional. If you omit it, the system uses a default value for that parameter. The default value is ``darkblue``.
    func medium20(color: Color = .darkBlue) -> some View{
        modifier(Medium20(color: color))
    }
    
    /// Set a system font, fixed size at 20, applies a regular font weight and sets the color of the foreground at elements displayed by this view.
    /// - Parameter color: Color of the foreground text.
    /// - Returns: The elements displayed by this view with the font, size, weight, and color applied.
    /// - Note: The color parameter are optional. If you omit it, the system uses a default value for that parameter. The default value is ``darkblue``.
    func regular20(color: Color = .darkBlue) -> some View{
        modifier(Regular20(color: color))
    }
    
    // MARK: size 18
    
    /// Set a system font, fixed size at 18, applies a bold font weight and sets the color of the foreground at elements displayed by this view.
    /// - Parameter color: Color of the foreground text.
    /// - Returns: The elements displayed by this view with the font, size, weight, and color applied.
    /// - Note: The color parameter are optional. If you omit it, the system uses a default value for that parameter. The default value is ``darkblue``.
    func bold18(color: Color = .darkBlue) -> some View{
        modifier(Bold18(color: color))
    }
    
    // MARK: size 17
    
    /// Set a system font, fixed size at 17, applies a bold font weight and sets the color of the foreground at elements displayed by this view.
    /// - Parameter color: Color of the foreground text.
    /// - Returns: The elements displayed by this view with the font, size, weight, and color applied.
    /// - Note: The color parameter are optional. If you omit it, the system uses a default value for that parameter. The default value is ``darkblue``.
    func bold17(color: Color = .darkBlue) -> some View{
        modifier(Bold17(color: color))
    }
    
    /// Set a system font, fixed size at 17, applies a medium font weight and sets the color of the foreground at elements displayed by this view.
    /// - Parameter color: Color of the foreground text.
    /// - Returns: The elements displayed by this view with the font, size, weight, and color applied.
    /// - Note: The color parameter are optional. If you omit it, the system uses a default value for that parameter. The default value is ``darkblue``.
    func medium17(color: Color = .darkBlue) -> some View{
        modifier(Medium17(color: color))
    }
    
    // MARK: size 16
    
    /// Set a system font, fixed size at 16, applies a bold font weight and sets the color of the foreground at elements displayed by this view.
    /// - Parameter color: Color of the foreground text.
    /// - Returns: The elements displayed by this view with the font, size, weight, and color applied.
    /// - Note: The color parameter are optional. If you omit it, the system uses a default value for that parameter. The default value is ``darkblue``.
    func bold16(color: Color = .darkBlue) -> some View{
        modifier(Bold16(color: color))
    }
    
    /// Set a system font, fixed size at 16, applies a semibold font weight and sets the color of the foreground at elements displayed by this view.
    /// - Parameter color: Color of the foreground text.
    /// - Returns: The elements displayed by this view with the font, size, weight, and color applied.
    /// - Note: The color parameter are optional. If you omit it, the system uses a default value for that parameter. The default value is ``darkblue``.
    func semibold16(color: Color = .darkBlue) -> some View{
        modifier(Semibold16(color: color))
    }
    
    /// Set a system font, fixed size at 16, applies a regular font weight and sets the color of the foreground at elements displayed by this view.
    /// - Parameter color: Color of the foreground text.
    /// - Returns: The elements displayed by this view with the font, size, weight, and color applied.
    /// - Note: The color parameter are optional. If you omit it, the system uses a default value for that parameter. The default value is ``darkblue``.
    func regular16(color: Color = .darkBlue) -> some View{
        modifier(Regular16(color: color))
    }
    
    /// Set a system font, fixed size at 16, applies a light font weight and sets the color of the foreground at elements displayed by this view.
    /// - Parameter color: Color of the foreground text.
    /// - Returns: The elements displayed by this view with the font, size, weight, and color applied.
    /// - Note: The color parameter are optional. If you omit it, the system uses a default value for that parameter. The default value is ``darkblue``.
    func light16(color: Color = .darkBlue) -> some View{
        modifier(Light16(color: color))
    }
    
    // MARK: size 15
    
    /// Set a system font, fixed size at 15, applies a semibold font weight and sets the color of the foreground at elements displayed by this view.
    /// - Parameter color: Color of the foreground text.
    /// - Returns: The elements displayed by this view with the font, size, weight, and color applied.
    /// - Note: The color parameter are optional. If you omit it, the system uses a default value for that parameter. The default value is ``darkblue``.
    func semibold15(color: Color = .darkBlue) -> some View{
        modifier(Semibold15(color: color))
    }
    
    // MARK: size 14
    
    /// Set a system font, fixed size at 14, applies a medium font weight and sets the color of the foreground at elements displayed by this view.
    /// - Parameter color: Color of the foreground text.
    /// - Returns: The elements displayed by this view with the font, size, weight, and color applied.
    /// - Note: The color parameter are optional. If you omit it, the system uses a default value for that parameter. The default value is ``darkblue``.
    func medium14(color: Color = .darkBlue) -> some View{
        modifier(Medium14(color: color))
    }
    
    /// Set a system font, fixed size at 14, applies a light font weight and sets the color of the foreground at elements displayed by this view.
    /// - Parameter color: Color of the foreground text.
    /// - Returns: The elements displayed by this view with the font, size, weight, and color applied.
    /// - Note: The color parameter are optional. If you omit it, the system uses a default value for that parameter. The default value is ``darkblue``.
    func light14(color: Color = .darkBlue) -> some View{
        modifier(Light14(color: color))
    }
    
    // MARK: size 12
    
    /// Set a system font, fixed size at 12, applies a regular font weight and sets the color of the foreground at elements displayed by this view.
    /// - Parameter color: Color of the foreground text.
    /// - Returns: The elements displayed by this view with the font, size, weight, and color applied.
    /// - Note: The color parameter are optional. If you omit it, the system uses a default value for that parameter. The default value is ``darkblue``.
    func regular12(color: Color = .darkBlue) -> some View{
        modifier(Regular12(color: color))
    }
    
    // MARK: - SF COMPACT
    
    // MARK: size 20
    
    /// Set a SFCompact font, fixed size at 20, applies a medium font weight and sets the color of the foreground at elements displayed by this view.
    /// - Parameter color: Color of the foreground text.
    /// - Returns: The elements displayed by this view with the font, size, weight, and color applied.
    /// - Note: The color parameter are optional. If you omit it, the system uses a default value for that parameter. The default value is ``darkblue``.
    func compactMedium20(color: Color = .darkBlue) -> some View{
        modifier(CompactMedium20(color: color))
    }
    
    // MARK: size 16
    
    /// Set a SFCompact font, fixed size at 16, applies a medium font weight and sets the color of the foreground at elements displayed by this view.
    /// - Parameter color: Color of the foreground text.
    /// - Returns: The elements displayed by this view with the font, size, weight, and color applied.
    /// - Note: The color parameter are optional. If you omit it, the system uses a default value for that parameter. The default value is ``darkblue``.
    func compactMedium16(color: Color = .darkBlue) -> some View{
        modifier(CompactMedium16(color: color))
    }
    
    /// Set a SFCompact font, fixed size at 16, applies a regular font weight and sets the color of the foreground at elements displayed by this view.
    /// - Parameter color: Color of the foreground text.
    /// - Returns: The elements displayed by this view with the font, size, weight, and color applied.
    /// - Note: The color parameter are optional. If you omit it, the system uses a default value for that parameter. The default value is ``darkblue``.
    func compactRegular16(color: Color = .darkBlue) -> some View{
        modifier(CompactRegular16(color: color))
    }
}

/// Views created in order to show the use of custom ViewModifier for typographic variants used within the app.
struct TextViewExtension_Previews: PreviewProvider {
    
    static var previews: some View {
        
        // SF PRO
        VStack(alignment: .leading, spacing: 40){
            
            // Size 23
            VStack(alignment: .leading){
                Text("This view is written in")
                Text("SF PRO BOLD 23")
            }.bold23()
            
            // Size 20
            VStack(alignment: .leading, spacing: 10){
                
                VStack(alignment: .leading){
                    Text("This view is written in")
                    Text("SF PRO BOLD 20")
                }.bold20()
                
                VStack(alignment: .leading){
                    Text("This view is written in")
                    Text("SF PRO SEMIBOLD 20")
                }.semibold20()
                
                VStack(alignment: .leading){
                    Text("This view is written in")
                    Text("SF PRO MEDIUM 20")
                }.medium20()
                
                VStack(alignment: .leading){
                    Text("This view is written in")
                    Text("SF PRO REGULAR 20")
                }.regular20()
                
            }
            
            // Size 18
            VStack(alignment: .leading){
                Text("This view is written in")
                Text("SF PRO BOLD 18")
            }.bold18()
            
            // Size 17
            VStack(alignment: .leading, spacing: 10){
                
                VStack(alignment: .leading){
                    Text("This view is written in")
                    Text("SF PRO BOLD 17")
                }.bold17()
                
                VStack(alignment: .leading){
                    Text("This view is written in")
                    Text("SF PRO MEDIUM 17")
                }.medium17()
                
            }
            
            // Size 16
            VStack(alignment: .leading, spacing: 10){
                
                VStack(alignment: .leading){
                    Text("This view is written in")
                    Text("SF PRO BOLD 16")
                }.bold16()
                
                VStack(alignment: .leading){
                    Text("This view is written in")
                    Text("SF PRO SEMIBOLD 16")
                }.semibold16()
                
                VStack(alignment: .leading){
                    Text("This view is written in")
                    Text("SF PRO REGULAR 16")
                }.regular16()
                
                VStack(alignment: .leading){
                    Text("This view is written in")
                    Text("SF PRO LIGHT 16")
                }.light16()
                
            }
            
            // Size 15
            VStack(alignment: .leading){
                Text("This view is written in")
                Text("SF PRO SEMIBOLD 15")
            }.semibold15()
            
            // Size 14
            VStack(alignment: .leading, spacing: 10){
                
                VStack(alignment: .leading){
                    Text("This view is written in")
                    Text("SF PRO MEDIUM 14")
                }.medium14()
                
                VStack(alignment: .leading){
                    Text("This view is written in")
                    Text("SF PRO LIGHT 14")
                }.light14()
            }
            
            // Size 12
            VStack(alignment: .leading){
                Text("This view is written in")
                Text("SF PRO REGULAR 12")
            }.regular12()
            
        }
        .padding()
        .preferredColorScheme(.light)
        .previewLayout(.sizeThatFits)
        .previewDisplayName("SF Pro")
        
        
        // SF COMPACT
        VStack(alignment: .leading, spacing: 40){
            
            // Size 20
            VStack(alignment: .leading){
                Text("This view is written in")
                Text("SF COMPACT MEDIUM 20")
            }.compactMedium20()
            
            
            // Size 16
            VStack(alignment: .leading, spacing: 10){
                
                VStack(alignment: .leading){
                    Text("This view is written in")
                    Text("SF COMPACT MEDIUM 16")
                }.compactMedium16()
                
                VStack(alignment: .leading){
                    Text("This view is written in")
                    Text("SF COMPACT REGULAR 16")
                }.compactRegular16()
                
            }
            
        }
        .padding()
        .preferredColorScheme(.light)
        .previewLayout(.sizeThatFits)
        .previewDisplayName("SF Compact")
    }
}
