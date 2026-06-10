//
//  Extensions.swift
//  Ludwig App
//
//  Created by Gianluca Annina on 26/07/22.
//
import SwiftUI


//Custom shape modifier
extension Shape {
    /// A style applicable to any shape to give it a border with the the accent color and, by default, a white fill.
    /// - Parameter color: The fill color of the shape, white by default.
    func borderedStyle(color: Color = .white, strokeColor: Color = .lightOrange, lineWidth: CGFloat = 0.6)-> some View {
        ZStack{
            self
                .foregroundColor(color)
            self
                .stroke(strokeColor, lineWidth: lineWidth)
            
        }
    }
}

/// Set a circle around the tag if it is selected, otherwise set an opacity to 0.3.
struct TagBorder: ViewModifier {
    /// A Boolean value indicating that the tag has been selected.
    var isSelected: Bool
    
    func body(content: Content) -> some View {
        
        content
            .opacity(isSelected ? 1 : 0.3)
            .overlay{
                Circle()
                    .strokeBorder(isSelected ? Color.darkBlue : .clear, lineWidth: DynamicWidth.w3)
                    .frame(width: DynamicWidth.w33, height: DynamicHeight.h33)
            }
    }
}

extension View{
    
    /// Set a circle around the tag if it is selected, otherwise set an opacity to 0.3.
    /// - Parameter isSelected: A Boolean value indicating that the tag has been selected.
    /// - Returns: The tag with a circle around it if selected, otherwise set an opacity to 0.3.
    func tagBorder(isSelected: Bool) -> some View{
        modifier(TagBorder(isSelected: isSelected))
    }
}

#if os(macOS)
extension NSImage {
    /// a function that transform an NSImage into a Data in order to upload on the FM database
    /// - Parameters:
    ///   - size: the wanted size
    ///   - imageInterpolation: the interpolation quality
    /// - Returns: returns the data of the image in order to insert it in filemaker
    func pngData(
        size: CGSize,
        imageInterpolation: NSImageInterpolation = .high
    ) -> Data? {
        guard let bitmap = NSBitmapImageRep(
            bitmapDataPlanes: nil,
            pixelsWide: Int(size.width),
            pixelsHigh: Int(size.height),
            bitsPerSample: 8,
            samplesPerPixel: 4,
            hasAlpha: true,
            isPlanar: false,
            colorSpaceName: .deviceRGB,
            bitmapFormat: [],
            bytesPerRow: 0,
            bitsPerPixel: 0
        ) else {
            return nil
        }
        
        bitmap.size = size
        NSGraphicsContext.saveGraphicsState()
        NSGraphicsContext.current = NSGraphicsContext(bitmapImageRep: bitmap)
        NSGraphicsContext.current?.imageInterpolation = imageInterpolation
        draw(
            in: NSRect(origin: .zero, size: size),
            from: .zero,
            operation: .copy,
            fraction: 1.0
        )
        NSGraphicsContext.restoreGraphicsState()
        
        return bitmap.representation(using: .png, properties: [:])
    }
}
#endif


extension View {
    /// Applies the given transform if the given condition evaluates to true.
    /// - Parameters:
    ///   - condition: The condition to evaluate.
    ///   - transform: The transform to apply to the source View.
    /// - Returns: Either the original View or the modified View if the condition is true.
    @ViewBuilder func `if`<Content: View>(_ condition: @autoclosure () -> Bool, transform: (Self) -> Content) -> some View {
        if condition() {
            transform(self)
        } else {
            self
        }
    }
}


extension String {
    func toMarkdown() -> AttributedString {
        do {
            return try AttributedString(markdown: self)
        } catch {
            print("Error parsing Markdown for string \(self): \(error)")
            return AttributedString(self)
        }
    }
}
