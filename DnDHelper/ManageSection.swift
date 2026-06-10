//
//  ManageParentView.swift
//  Ludwig App
//
//  Created by Alessandro Alberti on 13/12/21.
//

import SwiftUI

///This View switches the ManageView between the various scopes (Patients, Operators, Activities) using a ScopeSelectorView
struct ManageSection: View {
   @EnvironmentObject var settings: Settings
    @State var patientsData: Character
    @Binding var entitySelected: Int
    
    let vstackSpacing = dynamicHeight(20)
    let vstackPaddingHorizontal = dynamicWidth(16)
    let vstackPaddingBottom = dynamicHeight(25)
    var body: some View {
            VStack(alignment: .leading, spacing: vstackSpacing) {
                
                EntitiesSegmentedControl(selection: $entitySelected)
                /*
                switch settings.scope {
                case .patients:
                    ManageView(elements: [patientsData])
                case .operators:
                    ManageView(elements: operatorsData)
                case .activities:
                    ManageView(elements: activitiesData)
                }*/
            }
            .padding(.horizontal, vstackPaddingHorizontal)
                .padding(.bottom, vstackPaddingBottom)

        .onChange(of: settings.haveDeletedSomething, perform: {_ in
            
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
