//
//  ManageView.swift
//  Ludwig App
//
//  Created by Alessandro Alberti on 11/12/21.
//

import SwiftUI

/// View of "Gestisci" within which the various components are placed
struct ManageView<T: ObjectProtocol>: View {
    @ObservedObject var elements: T
    @EnvironmentObject var settings: Settings
    @State var tempElement = T.elementType.init()
    
    ///Variable indicating that a save of the changes made
    @State var isSaved: Bool = false
    
    /// Index of the currently selected segment (0 for the DataView, 1 for UnavailabilityView).
    @State var selectedSegment: Int = 0
    
    ///Variable that indicates whether the edit mode is active
    var isSaveButtonActive: Bool{
        if !elements.list.isEmpty{
            return elements.list[elements.selectedIndex].isNewlyCreated || settings.isEditing
        }else{
            return false
        }
    }
    
    init(elements: T){
        self.elements = elements
        self.tempElement = elements.getSelectedElement() ?? T.elementType.init()
    }
    
    let hstackSpacing = dynamicWidth(30)
    let saveBeforeTextWidth = dynamicWidth(289)
    let saveBeforeTextHeight = dynamicHeight(46)
    let roundedRectangleCornerRadius = dynamicWidth(10)
    let roundedRectangleLineWidth = dynamicWidth(3)
    let hstackFrameHeight = dynamicHeight(46)
    let hstackFramePaddingHorizontal = dynamicWidth(40)
    let generalVStackPaddingVertical = dynamicHeight(30)
    var body: some View {
        HStack(spacing: hstackSpacing) {
            // List
            VStack{
                if Activities() is T{
                    ActivityListView(activitiesData: elements as! Activities, isCalendar: selectedSegment == 1, isHospitalizationRoom: .constant(false), isSaved: $isSaved)
                }else{
                    ListView(elements: elements, isCalendar: false, isUnavailability: selectedSegment == 1, isSaved: $isSaved)
                }
            }
            .disabled(settings.isEditing)
            .onTapGesture {
                if settings.isEditing{
                    settings.editingSomething = true
                    playAlertSystemSound()
                }
            }
            
            VStack(spacing: 0) {
                if settings.scope != .activities && !elements.list.isEmpty || settings.scope == .activities && !settings.locationIsEmpty && settings.network.connected{
                    
                    // Error
                    HStack{
                        if settings.editingSomething{
                            Text("Salva prima di proseguire")
                                .customText(size: 18, weight: .bold, color: .red)
                                .frame(width: saveBeforeTextWidth, height: saveBeforeTextHeight)
                                .background(
                                    RoundedRectangle(cornerRadius: roundedRectangleCornerRadius)
                                        .borderedStyle(strokeColor: .red, lineWidth: roundedRectangleLineWidth)
                                )
                        }
                        Spacer()
                        
                        // Segmented Control
                        if settings.scope != .activities{
                            ManageSegmentedControl(selection: $selectedSegment)
                        }
                    }
                    .frame(height: hstackFrameHeight)
                    .padding(.horizontal, hstackFramePaddingHorizontal)
                    
                    VStack{
                        // Data Views
                        if selectedSegment == 0{
                            
                            if Operators() is T {
                                OperatorDataView(operators: elements as! Operators, isSaveButtonActive: isSaveButtonActive)
                            } else if Patients() is T {
                                PatientDataView(patients: elements as! Patients)
                            } else if Activities() is T {
                                ActivityDataView(activities: elements as! Activities)
                            }
                            
                            Spacer()
                            // Unavailability View
                        } else{
                            UnavailabilityView(elements: elements, isSaveButtonActive: isSaveButtonActive)
                        }
                    }
                    //                        .frame(height: dynamicHeight(818), alignment: .top)
                    
                    
                    if !elements.list.isEmpty{
                        // Buttons
                        ManageButtonsView(elements: elements, tempElement: $tempElement, isSaved: $isSaved, selectedSegment: selectedSegment, isSaveButtonActive: isSaveButtonActive)
                    }
                } else{
                    VStack{
                        if !settings.network.connected{
                            Text("Impossibile caricare i dati")
                        } else{
                            Text("Clicca + per aggiungere \(checkScope())")
                        }
                    }
                    .regular20()
                    .frame(maxHeight: .infinity)
                }
            }.padding(.vertical, generalVStackPaddingVertical)
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
                .displayAlert(from: $settings.manageSectionAlert)
                .background(
                    RoundedRectangle(cornerRadius: 30)
                        .borderedStyle()
                )
            
        }
        //        .onChange(of: elements.getSelectedElement()){ _ in
        //            self.tempElement = elements.getSelectedElement() ?? T.elementType.init()
        //        }
        
    }
    
    func checkScope() -> String{
        switch settings.scope{
        case .patients:
            return "un paziente"
        case .operators:
            return "un operatore"
        case .activities:
            return "un'attività"
        }
    }
}

