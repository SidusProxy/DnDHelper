//
//  Functions.swift
//  Ludwig App
//
//  Created by Alessandro Alberti on 24/02/22.
//

import Foundation
import SwiftUI
import AudioToolbox

let calendarSpacing = dynamicHeight(28.5)
let HCalendarSpacing = DynamicWidth.w40


/// This Function adapts the size from the prototype to the current screen
/// - Parameter value: value description
/// - Returns: description
func dynamicSize(_ size: CGFloat) -> CGFloat{
    
    var screenWidth: CGFloat
    
#if os(macOS)
    screenWidth = NSScreen.main!.frame.width
#else
    screenWidth = UIScreen.main.bounds.size.width
#endif
    
    let newSize = size * screenWidth / 1920
    
    return newSize
}


func dynamicWidth(_ size: CGFloat) -> CGFloat{

    var screenWidth: CGFloat
    
#if os(macOS)
    screenWidth = NSScreen.main!.frame.width
#else
    screenWidth = UIScreen.main.bounds.size.width
#endif
    
    let newSize = size * screenWidth / 1920

    return newSize
}

func dynamicHeight(_ size: CGFloat) -> CGFloat{
    
    var screenHeight: CGFloat
    
#if os(macOS)
    screenHeight = NSScreen.main!.frame.height
#else
    screenHeight = UIScreen.main.bounds.size.height
#endif
    
    let newSize = size * screenHeight / 1200
    
    return newSize
}


/// This function returns by default the working days of the current week,
/// month and weekOffset are used to change the week
/// - Parameters:
///   - month: will change the week month, leaving the days unchanged
///   - weekOffset: is used to shift the current week, +1 or -1 will shift by 7 days
func getDatesFromWeek(month: Date, weekOffset: Double = 0) -> [Date] {
    let calendar = Calendar.current
    
    let monthComponent = calendar.dateComponents([.month], from: month)
    
    var day = calendar.startOfDay(for: month)
    
    //Change the day's month
    var components = calendar.dateComponents([.year, .month, .day, .hour, .minute, .second], from: day)
    components.month = monthComponent.month
    day = calendar.date(from: components) ?? Date()
    
    //Add weekOffset * 7days
    day += (60 * 60 * 24 * 7 * weekOffset)
    
    let dayOfWeek = calendar.component(.weekday, from: day)
    let weekdays = calendar.range(of: .weekday, in: .weekOfYear, for: day)!
    let days = (weekdays.lowerBound ..< weekdays.upperBound)
        .compactMap {
            calendar.date(byAdding: .day, value: $0 - dayOfWeek, to: day)
        }
        .filter {
            !calendar.isDateInWeekend($0)
        }
    return days
}




/// This function returns by default the working days of the current week,
/// month and weekOffset are used to change the week
/// - Parameters:
///   - month: will change the week month, leaving the days unchanged
///   - weekOffset: is used to shift the current week, +1 or -1 will shift by 7 days
func getDatesFromWeekPopover(month: Date, weekOffset: Double = 0) -> [Date] {
    let calendar = Calendar.current
    
    let monthComponent = calendar.dateComponents([.month,.year], from: month)
    
    var day = calendar.startOfDay(for: Date())
    
    //Change the day's month
    var components = calendar.dateComponents([.year, .month, .day, .hour, .minute, .second], from: day)
    components.month = monthComponent.month
    components.year = monthComponent.year
    day = calendar.date(from: components) ?? Date()
    
    //Add weekOffset * 7days
    day += (60 * 60 * 24 * 7 * weekOffset)
    
    let dayOfWeek = calendar.component(.weekday, from: day)
    let weekdays = calendar.range(of: .weekday, in: .weekOfYear, for: day)!
    let days = (weekdays.lowerBound ..< weekdays.upperBound)
        .compactMap {
            calendar.date(byAdding: .day, value: $0 - dayOfWeek, to: day)
        }
        .filter {
            !calendar.isDateInWeekend($0)
        }
    return days
}


/// This function returns by default the working days of the current week,
/// month and weekOffset are used to change the week
/// - Parameters:
///   - month: will change the week month, leaving the days unchanged
///   - weekOffset: is used to shift the current week, +1 or -1 will shift by 7 days
func getDatesFromWeekLittleCalendar(month: Date, weekOffset: Double = 1, year: Int) -> [Date] {
    let calendar = Calendar.current
    
    let monthComponent = calendar.dateComponents([.month], from: month)
    var day = calendar.startOfDay(for: Date())
    
    //Change the day's month
    var components = calendar.dateComponents([.year, .month, .day, .hour, .minute, .second], from: day)
    components.day = 15
    components.month = monthComponent.month
    components.year = year
    day = calendar.date(from: components) ?? Date()

    //Add weekOffset * 7days
    day += (60 * 60 * 24 * 7 * weekOffset)
    
    let dayOfWeek = calendar.component(.weekday, from: day)
    let weekdays = calendar.range(of: .weekday, in: .weekOfYear, for: day)!
    let days = (weekdays.lowerBound ..< weekdays.upperBound)
        .compactMap {
            calendar.date(byAdding: .day, value: $0 - dayOfWeek, to: day)
        }
        .filter {
            !calendar.isDateInWeekend($0)
        }
    return days
}



/// This function provides the space of a specific duration on a calendar.
///- Parameters:
///   - duration: The duration (`TimeInterval`) to convert in to length (the duration on the calendar).
///   - spacing: The spacing between each line, 28 by default.
/// - Returns: The converted duration.
///
/// Having the line's frame to 0 in CalendarElement simplifies a lot this function, here how it was calculated before:
///  ```swift
///  let thickHeight = 2.0
///  let thinHeight = 0.5
///  let nOfHours = minutes/60
///  let nOfHoursRounded = nOfHours.rounded(.up)
///  //Spacing
///  nOf15Min * spacing
///  //All thick lines heights
///  + nOfHoursRounded * thickHeight
///  //All thin lines heights
///  + (nOf15Min - nOfHoursRounded) * thinHeight
///  ```
///  and here it is now:
///  ```swift
///  nOf15Min * spacing
///  ```
func calculateEventHeight(duration: TimeInterval, isVerticalCalendar: Bool) -> CGFloat{
    let calendarSpacing = isVerticalCalendar ? DynamicHeight.h28_5 : DynamicWidth.w40
    
    let minutes = duration / 60
    let nOf15Min = minutes/15
    return CGFloat(nOf15Min * calendarSpacing)
}



func calculatingEventOffset(startTime: Date, isVerticalCalendar: Bool, duration: TimeInterval) -> CGFloat{
    let eventTimeComponents = Calendar.current.dateComponents([.hour, .minute], from: startTime)
    let eventTime = Calendar.current.date(from: eventTimeComponents)!
    ///The center of the calendar
    let calendarStartTime = Calendar.current.date(from: DateComponents(hour: 13, minute: 0))!
    
    let delta = eventTime.timeIntervalSinceReferenceDate - calendarStartTime.timeIntervalSinceReferenceDate
   
    ///Adds half the size of the card because the anchor point is the center
    return calculateEventHeight(duration: delta, isVerticalCalendar: isVerticalCalendar) + calculateEventHeight(duration: duration/2, isVerticalCalendar: isVerticalCalendar)
}

func calculatingEventOffset(startTime: Date, isVerticalCalendar: Bool) -> CGFloat{
    let eventTimeComponents = Calendar.current.dateComponents([.hour, .minute], from: startTime)
    let eventTime = Calendar.current.date(from: eventTimeComponents)!
    ///The center of the calendar
    let calendarStartTime = Calendar.current.date(from: DateComponents(hour: 13, minute: 0))!
    
    let delta = eventTime.timeIntervalSinceReferenceDate - calendarStartTime.timeIntervalSinceReferenceDate
   
    ///Adds half the size of the card because the anchor point is the center
    return calculateEventHeight(duration: delta, isVerticalCalendar: isVerticalCalendar)
}

func calculatingTimeHandOffset(date: Date, isVerticalCalendar: Bool) -> CGFloat{
    let timeHandCompontent = Calendar.current.dateComponents([.hour, .minute], from: date)
    let nowTime = Calendar.current.date(from: timeHandCompontent)!
    
    let calendarStartTime = Calendar.current.date(from: DateComponents(hour: 8, minute: 0))!
    let calendarEndTime = Calendar.current.date(from: DateComponents(hour: 18, minute: 0))!
    
    let delta: Double
    if nowTime >= calendarStartTime && nowTime <= calendarEndTime{
        delta = nowTime.timeIntervalSinceReferenceDate - calendarStartTime.timeIntervalSinceReferenceDate
    }
    else{
        delta = -10000
    }
    
    return calculateEventHeight(duration: delta, isVerticalCalendar: isVerticalCalendar) - (calculateEventHeight(duration: 60*60, isVerticalCalendar: isVerticalCalendar) * 5)
}

///The reverse function of calculateEventHeight(duration:spacing:)
func calculateDuration(from offset: CGFloat, spacing: Double = calendarSpacing) -> TimeInterval{
    let nOf15Min = offset / spacing
    let minutes = nOf15Min * 15
    let seconds = minutes * 60
    
    return seconds
}


func formatData(date: Date, format: String)-> String {
    let dayFormatter = DateFormatter()
    let _ = dayFormatter.locale = Locale(identifier: "it_IT")
    let _ = dayFormatter.dateFormat = format
    
    return dayFormatter.string(from: date).capitalized
}


//MARK: - Functions on the model


/// A function to **create** and add an empty, generic element of type `ElementProtocol` to the list of type `ObjectProtocol` in the position 0 and update the `ObjectProtocol/selectedIndex`
/// - Parameter elements: The list in witch the element is added, it must conform to the ObjectProtocol
func insertEmptyElement<Elements: ObjectProtocol>(in elements: Elements){
    elements.list.insert(Elements.elementType.init(), at: 0)
    elements.selectedIndex = 0
}

/// A function to **delete** the `selectedElement` from the list of type `ObjectProtocol` and update the `ObjectProtocol/selectedIndex` respectively.
/// - Parameter elements: the list in which the element is deleted,  it must conform to the `ObjectProtocol`
func deleteSelectedElement<Elements: ObjectProtocol>(from elements: Elements){
    Task {
        try await elements.deleteData()
    }
    
    DispatchQueue.main.async {
        let tempIndex = elements.selectedIndex
        
        if tempIndex != 0 {
            elements.selectedIndex -= 1
        }
        elements.list.remove(at: tempIndex)
    }
}

///Used to display the formatted duration in the CustomDurationPickerView
func stringFromDuration(_ duration: TimeInterval) -> String{
    let formatter = DateComponentsFormatter()
    //    formatter.unitsStyle = .abbreviated
    formatter.zeroFormattingBehavior = .pad
    formatter.allowedUnits = [.hour, .minute]
    return formatter.string(from: duration) ?? ""
}


//not used anymore, it's here just as a reminder
func createOrEditEvent(eventsData: Events, eventToModify: inout Event?, selectedPatient: inout Patient?, selectedActivity: inout Activity?, selectedOperator1: inout Operator?, selectedOperator2: inout Operator?, startTime: Date, endTime: Date) {
    
    
    //    if you are reading this is because i completely refused to fix this abomination wrote by the old pier. I am sorry i didn't want to lose my mind to fix this
    
    if (eventToModify == nil) {
        if (selectedPatient != nil &&  selectedActivity != nil && selectedOperator1 != nil && selectedOperator2 != nil) {
            
            let event = Event(activity: selectedActivity!, operatore: [selectedOperator1!, selectedOperator2!], patient: [selectedPatient!], startDate: startTime, endDate: endTime,notes: "")
            eventsData.list.append(event)
            
            Task {
                try? await eventsData.sendData(event: event)
            }
            
            // reset all the values after the creation
            selectedOperator1 = nil
            selectedOperator2 = nil
            selectedPatient = nil
            selectedActivity = nil
        }
        else if (selectedPatient != nil &&  selectedActivity != nil && selectedOperator1 != nil) {
            
            let event = Event(activity: selectedActivity!, operatore: [selectedOperator1!], patient: [selectedPatient!], startDate: startTime, endDate: endTime,notes: "")
            eventsData.list.append(event)
            
            Task{
                try? await eventsData.sendData(event: event)
            }
            
            // reset all the values after the creation
            selectedOperator1 = nil
            selectedPatient = nil
            selectedActivity = nil
        }else if (selectedPatient != nil &&  selectedActivity != nil) {
            
            let event = Event(activity: selectedActivity!, operatore: [], patient: [selectedPatient!], startDate: startTime, endDate: endTime,notes: "")
            eventsData.list.append(event)
            
            Task {
                try? await eventsData.sendData(event: event)
            }
            
            // reset all the values after the creation
            selectedOperator1 = nil
            selectedOperator2 = nil
            selectedPatient = nil
            selectedActivity = nil
        }
        
    }
    else {
        
        if (selectedPatient != nil &&  selectedActivity != nil && selectedOperator1 != nil && selectedOperator2 != nil) {
            
            if let index = eventsData.list.firstIndex(of: eventToModify!) {
                eventToModify = Event(activity: selectedActivity!, operatore: [selectedOperator1!, selectedOperator2!], patient: [selectedPatient!], startDate: startTime, endDate: endTime, id: eventsData.list[index].id,notes: "")
                
                //                                    let oldOperators = eventsData.list[index].operatore
                //
                eventsData.list[index] = eventToModify!
#if os(macOS)
                Task {
                    try? await eventsData.sendData(event: eventsData.list[index])
                                }
#endif
//                Task {
//                    try? await eventsData.sendData(event: eventToModify!)
//                }
                //                                    Task {
                //
                //                                        try? await eventsData.pushData(event: eventToModify!, oldOperators: oldOperators, dragHappened: false)
                //                                    }
            }
            
            
            // reset all the values after the modify
            selectedOperator1 = nil
            selectedOperator2 = nil
            selectedPatient = nil
            selectedActivity = nil
            eventToModify = nil
            
        }
        else if (selectedPatient != nil &&  selectedActivity != nil && selectedOperator1 != nil) {
            
            if let index = eventsData.list.firstIndex(of: eventToModify!) {
                
                eventToModify = Event(activity: selectedActivity!, operatore: [selectedOperator1!], patient: [selectedPatient!], startDate: startTime, endDate: endTime, id: eventsData.list[index].id,notes: "")
                
                
                //                                    let oldOperators = eventsData.list[index].operatore
                
                eventsData.list[index] = eventToModify!
#if os(macOS)
                Task {
                    try? await eventsData.sendData(event: eventsData.list[index])
                                }
#endif
                //                                    Task {
                //                                        try? await eventsData.pushData(event: eventToModify!, oldOperators: oldOperators, dragHappened: false)
                //                                    }
            }
            
            
            // reset all the values after the modify
            selectedOperator1 = nil
            selectedPatient = nil
            selectedActivity = nil
            eventToModify = nil
            
        }else if (selectedPatient != nil &&  selectedActivity != nil) {
            
            if let index = eventsData.list.firstIndex(of: eventToModify!) {
                
                eventToModify = Event(activity: selectedActivity!, operatore: [], patient: [selectedPatient!], startDate: startTime, endDate: endTime, id: eventsData.list[index].id,notes: "")
                
                
                //                                    let oldOperators = eventsData.list[index].operatore
                
                eventsData.list[index] = eventToModify!
#if os(macOS)
                Task {
                    try? await eventsData.sendData(event: eventsData.list[index])
                                }
#endif
                //                                    Task {
                //                                        try? await eventsData.pushData(event: eventToModify!, oldOperators: oldOperators, dragHappened: false)
                //                                    }
            }
            
            
            // reset all the values after the modify
            selectedOperator1 = nil
            selectedPatient = nil
            selectedActivity = nil
            eventToModify = nil
            
        }
    }
    
}


/// Retrieves all the names of the different locations
/// - Parameter array: string array with the locations
/// - Returns: the name of the locations
func getStringArrayLocation(array: LocationData) -> [String]{
    var tmpArray:[String] = []
    for tmp in array.Luoghi {
        tmpArray.append(tmp.nome)
    }
    return tmpArray
    
}

/// Retrieves all the names of the different operators type
/// - Parameter array: string array with the operators type
/// - Returns: the name of the operators type
func getStringArrayOperatorsType(array: OperatorsTypeData) -> [String]{
    var tmpArray:[String] = []
    for tmp in array.Operatori {
        tmpArray.append(tmp)
    }
    return tmpArray
    
}


func playAlertSystemSound(condition: Bool = true){
#if os(macOS)
    if condition{
        AudioServicesPlaySystemSound(SystemSoundID(kSystemSoundID_UserPreferredAlert))
    }
#endif
}

