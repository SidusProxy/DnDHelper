//
//  SideHoursView.swift
//  Ludwig App
//
//  Created by Alessandro Alberti on 05/04/22.
//

import SwiftUI

/// The bar on one side of the calendar containing the hours from 08.00 to 18.00.
struct SideHoursView: View{
    @EnvironmentObject var settings: Settings
    
    /// A Boolean value that indicates that the Calendar develops vertically.
    var isVerticalCalendar: Bool
    /// A Date value corresponding to the current time.
    @Binding var currentTime: Date
    
    
    var body: some View {
        
        if isVerticalCalendar{
            // MARK: - VERTICAL CALENDAR
            
            ZStack(alignment: .trailing){
                
                // MARK: HOURS
                VStack(spacing: DynamicHeight.h90){
                    ForEach(0..<11){ h in
                        Text(formatData(date: setHours(hoursToAdd: h), format: "HH:mm"))
                            .regular20(color: .grey4)
                            .opacity(hourOverlapsCurrentTime(hour: h + 8) ? 0 : 1)
                            .frame(height: DynamicHeight.h24, alignment: .top)
                    }
                }
                
                // MARK: TIMEHAND
                VStack{
                    Text(formatData(date: currentTime, format: "HH:mm"))
                        .regular16(color: .lightRed)
                    
                }
                .frame(height: 0)
                .offset(y: calculatingTimeHandOffset(date: currentTime, isVerticalCalendar: isVerticalCalendar))
                .padding(.trailing, DynamicWidth.w2)
                
                // MARK: BREAK
                if settings.scope == .operators {
                    OrientationBreak(isVerticalCalendar: true)
                        .padding(.trailing, DynamicWidth.w10)
                }
                
            }
            .frame(width: DynamicWidth.w123, alignment: .trailing)
            .padding(.trailing, DynamicWidth.w10)
            
        } else {
            // MARK: - HORIZONTAL CALENDAR
            
            // MARK: BREAK
            ZStack{
                if settings.scope == .operators {
                    OrientationBreak(isVerticalCalendar: false)
                        .padding(.bottom, DynamicHeight.h30)
                        .padding(.leading, DynamicWidth.w10)
                }
                
                // MARK: HOURS
                HStack(spacing: DynamicWidth.w107){
                    ForEach(0..<11){ h in
                        Text(formatData(date: setHours(hoursToAdd: h), format: "HH:mm"))
                            .regular20(color: .grey4)
                            .opacity(hourOverlapsCurrentTime(hour: h + 8) ? 0 : 1)
                            .padding(.top, DynamicHeight.h20)
                    }
                }
                
                //MARK: TIMEHAND
                HStack{
                    Text(formatData(date: currentTime, format: "HH:mm"))
                        .regular16(color: .lightRed)
                    
                }
                .frame(height: 0)
                .offset(x: calculatingTimeHandOffset(date: currentTime, isVerticalCalendar: isVerticalCalendar))
                .padding(.top, DynamicHeight.h30)
            }
        }
        
    }
    
    /// This function checks if the current time falls within a time interval of 10 or 15 minutes before or after the hour passed in input.
    /// - Parameter hour: The hour to check.
    /// - Returns: A Boolean value set to true if the hour overlaps the range, false otherwise.
    func hourOverlapsCurrentTime(hour: Int) -> Bool{
        let dateRange: ClosedRange<Date> = {
            
            let startRange = Calendar.current.date(bySettingHour: hour - 1, minute: isVerticalCalendar ? 50 : 45, second: 0, of: Date())!
            let endRange = Calendar.current.date(bySettingHour: hour, minute: isVerticalCalendar ? 10 : 15, second: 0, of: Date())!
            
            return startRange...endRange
        }()
        
        return dateRange.contains(currentTime)
    }
    
    /// This function sums the number of hours passed in input to the work start time (08:00).
    /// - Parameter hoursToAdd: Number of hours to add.
    /// - Returns: Returns the date with the added time.
    func setHours(hoursToAdd: Int) -> Date{
        let startRange: Date = Calendar.current.date(bySettingHour: 08, minute: 0, second: 0, of: Date())!
        
        return startRange.addingTimeInterval(TimeInterval(hoursToAdd * 3600))
    }
}


/// View created to show the Side Hours.
struct SideHoursView_Previews: PreviewProvider {
    static var previews: some View {
        SideHoursView(isVerticalCalendar: true, currentTime: .constant(Date()))
            .environmentObject(Settings())
            .padding()
            .preferredColorScheme(.light)
            .previewLayout(.sizeThatFits)
            .previewDisplayName("Vertical Calendar")
        
        SideHoursView(isVerticalCalendar: false, currentTime: .constant(Date()))
            .environmentObject(Settings())
            .padding()
            .frame(width: 1300, height: 200)
            .preferredColorScheme(.light)
            .previewLayout(.sizeThatFits)
            .previewDisplayName("Horizontal Calendar")
    }
}
