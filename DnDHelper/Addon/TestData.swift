import SwiftUI

//used only for testData
func dateFromComponents(day: Int, hour: Int, min: Int) -> Date {
    var components = Calendar.current.dateComponents([.day, .hour, .minute], from: Date())
    components.day = day
    components.hour = hour
    components.minute = min
    let date = Calendar.current.date(from: components) ?? .now
    return date
}


func dateFromTime(_ time: String) -> Date{
    let formatter = DateFormatter()
    formatter.dateFormat = "HH:mm"
    return formatter.date(from: "\(time)")!
}
