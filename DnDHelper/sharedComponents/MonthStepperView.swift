//
//  MonthSteppers.swift
//  Ludwig App
//
//  Created by Lucio De Rosa on 12/01/22.
//

import SwiftUI

///A custom implementation of a stepper for the months and year.
struct MonthStepperView: View {
    @EnvironmentObject var settings: Settings
    
    ///Variable that indicates if you are in the datapicker of the Manage section
    var isDataPicker: Bool
    ///Array with the 5 working days on which checks and operations are performed
    @Binding var data: [Date]
    
    let zstackPaddingHorizontalDataPicker = dynamicWidth(11)
    let zstackPaddingHorizontalNotDataPicker = dynamicWidth(36)
    let zstackFrameWidhHorizontalDataPicker = dynamicWidth(259)
    let zstackFrameWidhHorizontalNotDataPicker = dynamicWidth(46)
    let roundedRectangleCornerRadius = dynamicWidth(60)
    var body: some View {
        ZStack{
            if isDataPicker{
                HStack{
                    //MARK: Decrement Button
                    Button(action: decrementMonth) {
                        Image(systemName: "chevron.left.circle.fill")
                    }
                    .buttonStyle(IconButton())
                    ///Disabled if the previous month has already passed
                    .disabled(checkCurrentDate())
                    .onTapGesture {
                        playAlertSystemSound()
                    }
                    
                    Spacer()
                    
                    //MARK: Increment Button
                    Button(action: incrementMonth) {
                        Image(systemName: "chevron.right.circle.fill")
                    }
                    .buttonStyle(IconButton())
                    .onTapGesture {
                        playAlertSystemSound()
                    }
                }
            }
            
            //MARK: Text
            if isDataPicker{
                
                ///MONTH (e.g. September 2022)
                Text(formatData(date: checkCurrentMonth(), format: "MMMM"))
                    .bold20(color: .black)
                + Text(" \(formatData(date: checkCurrentMonth(), format: "yyyy"))")
                    .regular20(color: .black)
                
            }else{
                ///DIFFERENT YEARS (e.g. December 2022 / January 2023)
                if formatData(date: data[0], format: "yyyy") != formatData(date: data[4], format: "yyyy"){
                    Text(formatData(date: data[0], format: "MMMM"))
                        .bold20(color: .black)
                    + Text(" \(formatData(date: data[0], format: "yyyy"))")
                        .regular20(color: .black)
                    + Text(" / \(formatData(date: data[4], format: "MMMM"))")
                        .bold20(color: .black)
                    + Text(" \(formatData(date: data[4], format: "yyyy"))")
                        .regular20(color: .black)
                    
                    ///DIFFERENT MONTH (e.g. June / July 2022)
                } else if formatData(date: data[0], format: "MMMM") != formatData(date: data[4], format: "MMMM"){
                    Text("\(formatData(date: data[0], format: "MMMM")) / \(formatData(date: data[4], format: "MMMM"))")
                        .bold20(color: .black)
                    + Text(" \(formatData(date: data[0], format: "yyyy"))")
                        .regular20(color: .black)
                    
                    ///SAME MONTH (e.g. September 2022)
                }else{
                    Text(formatData(date: data[0], format: "MMMM"))
                        .bold20(color: .black)
                    + Text(" \(formatData(date: data[0], format: "yyyy"))")
                        .regular20(color: .black)
                }
            }
            
        }
        .padding(.horizontal, isDataPicker ? zstackPaddingHorizontalDataPicker : zstackPaddingHorizontalNotDataPicker)
        .frame(width: isDataPicker ? zstackFrameWidhHorizontalDataPicker : nil, height: zstackFrameWidhHorizontalNotDataPicker)
        .background{
            RoundedRectangle(cornerRadius: roundedRectangleCornerRadius)
                .borderedStyle()
        }
    }
    
    func incrementMonth(){
        let current = Calendar.current.dateComponents([.month, .year], from: checkCurrentMonth())
        var components = DateComponents()
        
        if current.month == 12 {
            components.day = 15
            components.month = 1
            components.year = (current.year ?? 0) + 1
        } else {
            components.day = 15
            components.month = (current.month ?? 0) + 1
            components.year = (current.year ?? 0)
        }
        
        data = getDatesFromWeekLittleCalendar(month: Calendar.current.date(from: components) ?? Date.now, weekOffset: 1, year: components.year!)
        
        
    }
    
    
    
    func decrementMonth(){
        let current = Calendar.current.dateComponents([.month, .year], from: checkCurrentMonth())
        var components = DateComponents()
        
        if current.month == 1 {
            components.day = 15
            components.year = (current.year ?? 0) - 1
            components.month = 12
        } else {
            components.day = 15
            components.year = (current.year ?? 0)
            components.month = (current.month ?? 0) - 1
        }
        
        data = getDatesFromWeekLittleCalendar(month: Calendar.current.date(from: components) ?? Date.now, weekOffset: 1, year: components.year!)
    }
    
    
    /// This function checks whether the month of the current day is earlier or not than the last day of the selected work week and returns one day (Monday or Friday)
    /// - Returns: Monday of the selected week if the current month is earlier than the selected week, otherwise Friday
    func checkCurrentMonth() -> Date{
        let currentMonth: Int = Int(formatData(date: Date(), format: "MM"))!
        
        if currentMonth == 12{
            return Int(formatData(date: data[4], format: "MM"))! == 12 ? data[4] : data[0]
        }
        return currentMonth < Int(formatData(date: data[4], format: "MM"))! ? data[0] : data[4]
    }
    
    /// This function checks if the month and year of the current day is the same as that of the selected week
    /// - Returns: `true` if the dates match, otherwise `false`
    func checkCurrentDate() -> Bool{
        return formatData(date: Date(), format: "MM/YY") == formatData(date: checkCurrentMonth(), format: "MM/YY") ? true : false
    }
    
}

//struct MonthStepperView_Previews: PreviewProvider {
//@State static var date = Date()
//    static var previews: some View {
//        MonthStepperView(date: $date)
//            .padding()
//            .previewLayout(.sizeThatFits)
//    }
//}
