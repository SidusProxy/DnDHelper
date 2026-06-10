//
//  CalendarRowElement.swift
//  Ludwig App
//
//  Created by Alessandro Alberti on 10/01/22.
//

import SwiftUI
import Foundation

/// Pattern used in the calendar to highlight 15 minute intervals, as well as hourly intervals.
struct CalendarElement: View {
    
    /// Index of the item within the calendar.
    var index: Int
    /// A Boolean value that indicates that the Calendar develops vertically.
    var isVerticalCalendar: Bool
    
    /**
     - Note:
     The frame set to 0 is used to ensure that the spacing does not consider the height of the row and to simplify the positioning of the cards.
     
     */
    
    var body: some View {
        
        if isVerticalCalendar{
            // MARK: - VERTICAL CALENDAR
            
            VStack(spacing: 0) {
                
                //MARK: THICK LINE
                Rectangle()
                    .frame(height: 2)
                    .frame(height: 0)
                    .padding(.bottom, DynamicHeight.h28_5)
                
                //MARK: THINE LINES
                ForEach(0 ..< 3) { item in
                    Rectangle()
                        .frame(height: 0.5)
                        .frame(height: 0)
                        .padding(.bottom, DynamicHeight.h28_5)
                }
                
                // MARK: CLOSING THICK LINE
                if index == 9{
                    Rectangle()
                        .frame(height: 2)
                        .frame(height: 1)
                }
                
            }
            .foregroundColor(.grey2)
        }else{
            // MARK: - HORIZONTAL CALENDAR
            
            HStack(spacing: 0){
                
                // MARK: THICK LINE
                Rectangle()
                    .frame(width: 2)
                    .frame(width: 0)
                    .padding(.trailing, DynamicWidth.w40)
                
                //MARK: THINE LINES
                ForEach(0 ..< 3) { item in
                    Rectangle()
                        .frame(width: 0.5)
                        .frame(width: 0)
                        .padding(.trailing, DynamicWidth.w40)
                }
                
                // MARK: CLOSING THICK LINE
                if index == 9{
                    Rectangle()
                        .frame(width: 2)
                        .frame(width: 1)
                }
            }
            .foregroundColor(.grey2)
        }
    }
}


/// View created to show the Calendar Element.
struct CalendarElement_Previews: PreviewProvider {
    static var previews: some View {
        CalendarElement(index: 9, isVerticalCalendar: true)
            .padding()
            .preferredColorScheme(.light)
            .frame(width: 100)
            .previewLayout(.sizeThatFits)
            .previewDisplayName("Vertical Calendar")
        
        CalendarElement(index: 9, isVerticalCalendar: false)
            .padding()
            .frame(height: 100)
            .preferredColorScheme(.light)
            .previewLayout(.sizeThatFits)
            .previewDisplayName("Horizontal Calendar")
    }
}

