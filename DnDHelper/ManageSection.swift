//
//  ManageParentView.swift
//  Ludwig App
//
//  Created by Alessandro Alberti on 13/12/21.
//

import SwiftUI

///This View switches the ManageView between the various scopes (Patients, Operators, Activities) using a ScopeSelectorView
struct ManageSection: View {
    @EnvironmentObject var patientsData: Patients
    @EnvironmentObject var operatorsData: Operators
    @EnvironmentObject var activitiesData: Activities
    @EnvironmentObject var eventsData: Events
    @EnvironmentObject var settings: Settings
    
    @Binding var entitySelected: Int
    
    let vstackSpacing = dynamicHeight(20)
    let vstackPaddingHorizontal = dynamicWidth(16)
    let vstackPaddingBottom = dynamicHeight(25)
    var body: some View {
            VStack(alignment: .leading, spacing: vstackSpacing) {
                
                EntitiesSegmentedControl(selection: $entitySelected)
                
                switch settings.scope {
                case .patients:
                    ManageView(elements: patientsData)
                case .operators:
                    ManageView(elements: operatorsData)
                case .activities:
                    ManageView(elements: activitiesData)
                }
            }
            .padding(.horizontal, vstackPaddingHorizontal)
                .padding(.bottom, vstackPaddingBottom)
//            .environment(\.geometry, CGSize(
//                width: geometry.size.width,
//                height: geometry.size.height)
//            )
        .onChange(of: settings.haveDeletedSomething, perform: {_ in
            if settings.haveDeletedSomething{
                Task{
                    try await eventsData.fetchData()
                }
                settings.haveDeletedSomething=false
            }
        })
    }
}

//struct ManageParentView_Previews: PreviewProvider {
//    static var previews: some View {
//        ManageSection()
//            .padding()
//            .padding(.top)
//            .frame(width: 1500, height: 1000)
//            .previewLayout(.sizeThatFits)
//    }
//}
