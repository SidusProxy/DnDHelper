//
//  TextViewModifier.swift
//  Ludwig App
//
//  Created by Vito Gallo on 26/05/23.
//

import SwiftUI

// MARK: - SF PRO

/// Set a system font, fixed a size, applies a font weight and sets the color of the foreground at elements displayed by this view.
struct CustomText: ViewModifier{
    /// Size of the text.
    let size: CGFloat
    /// Font weight of text.
    let weight: Font.Weight
    /// Color of the foreground text.
    let color: Color
    
    func body(content: Content) -> some View {
        let dynamicSize = dynamicWidth(size)
        
        content
            .font(.system(size: dynamicSize, weight: weight))
            .foregroundColor(color)
    }
}

// MARK: size 23

/// Set a system font, fixed size at 23, applies a bold font weight and sets the color of the foreground at elements displayed by this view.
struct Bold23: ViewModifier{
    /// Color of the foreground text.
    let color: Color
    
    func body(content: Content) -> some View {
        content
            .font(.system(size: DynamicWidth.w23, weight: .bold))
            .foregroundColor(color)
    }
}

// MARK: size 20

/// Set a system font, fixed size at 20, applies a bold font weight and sets the color of the foreground at elements displayed by this view.
struct Bold20: ViewModifier{
    /// Color of the foreground text.
    let color: Color
    
    func body(content: Content) -> some View {
        content
            .font(.system(size: DynamicWidth.w20, weight: .bold))
            .foregroundColor(color)
    }
}

/// Set a system font, fixed size at 20, applies a semibold font weight and sets the color of the foreground at elements displayed by this view.
struct Semibold20: ViewModifier{
    /// Color of the foreground text.
    let color: Color
    
    func body(content: Content) -> some View {
        content
            .font(.system(size: DynamicWidth.w20, weight: .semibold))
            .foregroundColor(color)
    }
}

/// Set a system font, fixed size at 20, applies a medium font weight and sets the color of the foreground at elements displayed by this view.
struct Medium20: ViewModifier{
    /// Color of the foreground text.
    let color: Color
    
    func body(content: Content) -> some View {
        content
            .font(.system(size: DynamicWidth.w20, weight: .medium))
            .foregroundColor(color)
    }
}

/// Set a system font, fixed size at 20, applies a regular font weight and sets the color of the foreground at elements displayed by this view.
struct Regular20: ViewModifier{
    /// Color of the foreground text.
    let color: Color
    
    func body(content: Content) -> some View {
        content
            .font(.system(size: DynamicWidth.w20, weight: .regular))
            .foregroundColor(color)
    }
}

// MARK: size 18

/// Set a system font, fixed size at 18, applies a bold font weight and sets the color of the foreground at elements displayed by this view.
struct Bold18: ViewModifier{
    /// Color of the foreground text.
    let color: Color
    
    func body(content: Content) -> some View {
        content
            .font(.system(size: DynamicWidth.w18, weight: .bold))
            .foregroundColor(color)
    }
}

// MARK: size 17

/// Set a system font, fixed size at 17, applies a bold font weight and sets the color of the foreground at elements displayed by this view.
struct Bold17: ViewModifier{
    /// Color of the foreground text.
    let color: Color
    
    func body(content: Content) -> some View {
        content
            .font(.system(size: DynamicWidth.w17, weight: .bold))
            .foregroundColor(color)
    }
}

/// Set a system font, fixed size at 17, applies a medium font weight and sets the color of the foreground at elements displayed by this view.
struct Medium17: ViewModifier{
    /// Color of the foreground text.
    let color: Color
    
    func body(content: Content) -> some View {
        content
            .font(.system(size: DynamicWidth.w17, weight: .medium))
            .foregroundColor(color)
    }
}

// MARK: size 16

/// Set a system font, fixed size at 16, applies a bold font weight and sets the color of the foreground at elements displayed by this view.
struct Bold16: ViewModifier{
    /// Color of the foreground text.
    let color: Color
    
    func body(content: Content) -> some View {
        content
            .font(.system(size: DynamicWidth.w16, weight: .bold))
            .foregroundColor(color)
    }
}

/// Set a system font, fixed size at 16, applies a semibold font weight and sets the color of the foreground at elements displayed by this view.
struct Semibold16: ViewModifier{
    /// Color of the foreground text.
    let color: Color
    
    func body(content: Content) -> some View {
        content
            .font(.system(size: DynamicWidth.w16, weight: .semibold))
            .foregroundColor(color)
    }
}

/// Set a system font, fixed size at 16, applies a regular font weight and sets the color of the foreground at elements displayed by this view.
struct Regular16: ViewModifier{
    /// Color of the foreground text.
    let color: Color
    
    func body(content: Content) -> some View {
        content
            .font(.system(size: DynamicWidth.w16, weight: .regular))
            .foregroundColor(color)
    }
}

/// Set a system font, fixed size at 16, applies a light font weight and sets the color of the foreground at elements displayed by this view.
struct Light16: ViewModifier{
    /// Color of the foreground text.
    let color: Color
    
    func body(content: Content) -> some View {
        content
            .font(.system(size: DynamicWidth.w16, weight: .light))
            .foregroundColor(color)
    }
}

// MARK: size 15

/// Set a system font, fixed size at 15, applies a semibold font weight and sets the color of the foreground at elements displayed by this view.
struct Semibold15: ViewModifier{
    /// Color of the foreground text.
    let color: Color
    
    func body(content: Content) -> some View {
        content
            .font(.system(size: DynamicWidth.w15, weight: .semibold))
            .foregroundColor(color)
    }
}

// MARK: size 14

/// Set a system font, fixed size at 14, applies a medium font weight and sets the color of the foreground at elements displayed by this view.
struct Medium14: ViewModifier{
    /// Color of the foreground text.
    let color: Color
    
    func body(content: Content) -> some View {
        content
            .font(.system(size: DynamicWidth.w14, weight: .medium))
            .foregroundColor(color)
    }
}

/// Set a system font, fixed size at 14, applies a light font weight and sets the color of the foreground at elements displayed by this view.
struct Light14: ViewModifier{
    /// Color of the foreground text.
    let color: Color
    
    func body(content: Content) -> some View {
        content
            .font(.system(size: DynamicWidth.w14, weight: .light))
            .foregroundColor(color)
    }
}

// MARK: size 12

/// Set a system font, fixed size at 12, applies a regular font weight and sets the color of the foreground at elements displayed by this view.
struct Regular12: ViewModifier{
    /// Color of the foreground text.
    let color: Color
    
    func body(content: Content) -> some View {
        content
            .font(.system(size: DynamicWidth.w12, weight: .regular))
            .foregroundColor(color)
    }
}

// MARK: - SF COMPACT

// MARK: size 20

/// Set a SFCompact font, fixed size at 20, applies a medium font weight and sets the color of the foreground at elements displayed by this view.
struct CompactMedium20: ViewModifier{
    /// Color of the foreground text.
    let color: Color
    
    func body(content: Content) -> some View {
        content
            .font(.custom("SFCompact-Medium", size: DynamicWidth.w20))
            .foregroundColor(color)
    }
}


// MARK: size 16

/// Set a SFCompact font, fixed size at 16, applies a medium font weight and sets the color of the foreground at elements displayed by this view.
struct CompactMedium16: ViewModifier{
    /// Color of the foreground text.
    let color: Color
    
    func body(content: Content) -> some View {
        content
            .font(.custom("SFCompact-Medium", size: DynamicWidth.w16))
            .foregroundColor(color)
    }
}


/// Set a SFCompact font, fixed size at 16, applies a regular font weight and sets the color of the foreground at elements displayed by this view.
struct CompactRegular16: ViewModifier{
    /// Color of the foreground text.
    let color: Color
    
    func body(content: Content) -> some View {
        content
            .font(.custom("SFCompact-Regular", size: DynamicWidth.w16))
            .foregroundColor(color)
    }
}
