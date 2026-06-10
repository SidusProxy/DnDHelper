//
//  RoundedCornersShape.swift
//  Ludwig App
//
//  Created by Vito Gallo on 03/10/22.
//

import SwiftUI


/// Draw a Shape by applying the corner radius only to specific angles
struct RoundedCornersShape: Shape {
    
    /// The width and height of the rounded corners
    var radius: CGFloat = .zero
    /// Corners on which you want to apply the cut
    var corners: RectCorner = .allCorners
    
    /// This function takes the dimensions of a View and draws a new path by modifying its angles
    /// - Parameter rect: The structure that contains the position and size of the rectangle or View on which you want to act
    /// - Returns: Returns a path that has the same dimensions as the starting View but with different angles
    func path(in rect: CGRect) -> Path {
        var path = Path()
        
        let p1 = CGPoint(x: rect.minX, y: corners.contains(.topLeft) ? rect.minY + radius  : rect.minY )
        let p2 = CGPoint(x: corners.contains(.topLeft) ? rect.minX + radius : rect.minX, y: rect.minY )
        
        let p3 = CGPoint(x: corners.contains(.topRight) ? rect.maxX - radius : rect.maxX, y: rect.minY )
        let p4 = CGPoint(x: rect.maxX, y: corners.contains(.topRight) ? rect.minY + radius  : rect.minY )
        
        let p5 = CGPoint(x: rect.maxX, y: corners.contains(.bottomRight) ? rect.maxY - radius : rect.maxY )
        let p6 = CGPoint(x: corners.contains(.bottomRight) ? rect.maxX - radius : rect.maxX, y: rect.maxY )
        
        let p7 = CGPoint(x: corners.contains(.bottomLeft) ? rect.minX + radius : rect.minX, y: rect.maxY )
        let p8 = CGPoint(x: rect.minX, y: corners.contains(.bottomLeft) ? rect.maxY - radius : rect.maxY )
        
        
        path.move(to: p1)
        path.addArc(tangent1End: CGPoint(x: rect.minX, y: rect.minY),
                    tangent2End: p2,
                    radius: radius)
        path.addLine(to: p3)
        path.addArc(tangent1End: CGPoint(x: rect.maxX, y: rect.minY),
                    tangent2End: p4,
                    radius: radius)
        path.addLine(to: p5)
        path.addArc(tangent1End: CGPoint(x: rect.maxX, y: rect.maxY),
                    tangent2End: p6,
                    radius: radius)
        path.addLine(to: p7)
        path.addArc(tangent1End: CGPoint(x: rect.minX, y: rect.maxY),
                    tangent2End: p8,
                    radius: radius)
        path.closeSubpath()
        
        return path
    }
}

/// Defines an OptionSet with corners to be rounded, just like in UIRectCorner
struct RectCorner: OptionSet {
    
    let rawValue: Int
    
    static let topLeft = RectCorner(rawValue: 1 << 0)
    static let topRight = RectCorner(rawValue: 1 << 1)
    static let bottomRight = RectCorner(rawValue: 1 << 2)
    static let bottomLeft = RectCorner(rawValue: 1 << 3)
    
    static let allCorners: RectCorner = [.topLeft, topRight, .bottomLeft, .bottomRight]
}

extension View {
    /// This function clips the view by applying the corner radius to the desired angles and draw a thin border
    /// - Parameters:
    ///   - radius: The width and height of the rounded corners
    ///   - corners: Corners on which you want to apply the cut
    ///   - color: Border color of the clip View
    /// - Returns: A view that clips this view to the corners on which the specified corner radius is applied
    func roundedCorners(radius: CGFloat, corners: RectCorner, strokeColor: Color = .lightOrange, lineWidth: CGFloat = dynamicWidth(1)) -> some View {
        clipShape( RoundedCornersShape(radius: radius, corners: corners) )
            .overlay(RoundedCornersShape(radius: radius, corners: corners).stroke(strokeColor, lineWidth: lineWidth))
    }
}
