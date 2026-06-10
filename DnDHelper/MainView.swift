//
//  ContentView.swift
//  Shared
//
//  Created by Alessandro Alberti on 01/12/21.
//

import SwiftUI


/// This is the main view of the application. it consists of the ``HeaderSection`` and the view within which the ``CalendarSection`` or the ``ManageSection`` are loaded.
struct MainView: View {
    @EnvironmentObject var settings: Settings
    
    /// A Boolean value indicating that the Calendar segment is selected.
    @State var calendarIsSelected = true
    /// Index of the selected entities.
    /// - Note: 0 for Patient, 1 for Operator, 2 for Places.
    @State var entitySelected = 0
    /// Width of the screen bounding rectangle, measured in points.
    var screenWidth: CGFloat = {
#if os(macOS)
        NSScreen.main!.frame.width
#else
        UIScreen.main.bounds.size.width
#endif
    }()
    
    var body: some View {
        VStack(spacing: DynamicHeight.h20){
            
            // MARK: HEADER SECTION
            HeaderSection(calendarIsSelected: $calendarIsSelected)
            
            if !calendarIsSelected {
                // MARK: MANAGE
                ManageSection(entitySelected: $entitySelected)
            } else {
                // MARK: CALENDAR
                CalendarSection(entitySelected: $entitySelected)
            }
            
        }
        .edgesIgnoringSafeArea(.top)
        .frame(width: screenWidth, height: nil)
        .background(Color.background)
        .onChange(of: calendarIsSelected){ _ in
            /// Set to `true` every time you switch from Calendar to Manage
            settings.saveIndex = true
            
            if !calendarIsSelected{
                // Assign an empty function to "disable" the keyboard side arrows functionality.
                settings.onRightArrow = {}
                settings.onLeftArrow = {}
            }
        }
        .onChange(of: settings.scope){ _ in
            /// Set to `false` every time the POV changes
            settings.saveIndex = false
            
            entitySelected = setEntitySelected()
        }
    }
    
    /// Set the index of the entity according to the selected ``Scope``.
    /// - Returns: Index of the selected entities.
    func setEntitySelected() -> Int{
        if settings.scope == .patients{
            return 0
        }else if settings.scope == .operators{
            return 1
        } else{
            return 2
        }
    }
}


struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        MainView()
            .environmentObject(Settings())
            .previewLayout(.sizeThatFits)
    }
}
