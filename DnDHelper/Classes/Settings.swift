//
//  Settings.swift
//  Ludwig App
//
//  Created by Alessandro Alberti on 24/03/22.
//

import SwiftUI


///General App's settings like Alert, App's `State` and keyboard shortcuts.
class Settings: ObservableObject {
    
    ///Network initialization
    @Published var network = Network()
    
    ///An alert that will appear only on the ManageSection
    ///
    ///When nil no alert is shown
    @Published var manageSectionAlert: Alert?
    ///An alert that will appear only on the CalendarSection
    ///
    ///When nil no alert is shown
    @Published var calendarSectionAlert: Alert?
    
    @Published var printMenu: PrintMenu?

    
    /// When the ManageSection is editing
    ///
    /// The POV change (ScopeSelectorView)  should be restricted when this value is `true`.
    @Published var isEditing = false
    
    ///Variable used to understand when to refresh the events in order to update the data after some patient/operator/activity has been deleted
    @Published var haveDeletedSomething = false
    
    /// Variable that indicates whether multiselection mode is active
    @Published var multiselectionMode = false
    
    /// Variable that indicates if it was selected to delete all the selected events or copy it
    @Published var multiDeletionMode = false
    
    ///Variable is set to `true` when switching from the CalendarSection - ManageSection but the POV does not change
    @Published var saveIndex = false
    
    ///Variable indicating the the selected POV
    @Published var scope: Scope = .patients
    
    
    ///Variable containing the days of the week displayed
    @Published var daysInWeek = getDatesFromWeek(month: Date(), weekOffset: 0)
    ///Is used to shift the current week, +1 or -1 will shift by 7 days
    @Published var weekOffset:Double = 0
    ///Day displayed on the calendar
    @Published var daySelected: Date = Date.now
    
    
    ///When the CreationEventView is not shown in the CalendarSection
    ///
    ///The POV change (ScopeSelectorView)  should be restricted when this value is `false`.
    @Published var isEventCreationHidden = true
    ///Variable used to describe if the notes section in event creation is visible
    @Published var isEventCreationExpanded = false
    
    ///The function to perform when the `LeftArrow` is clicked.
    @Published var onLeftArrow: ()->Void = {}
    ///The function to perform when the `RightArrow` is clicked.
    @Published var onRightArrow: ()->Void = {}
    ///The function to perform when the `UpArrow` is clicked.
    @Published var onUpArrow: ()->Void = {}
    ///The function to perform when the `DownArrow` is clicked.
    @Published var onDownArrow: ()->Void = {}
    /// Describes the horientation of the calendar
    @Published var isVCalendar: Bool = true
    ///Used for the error message
    @Published var isSaveButtonBeenClicked = false
    ///Used for the error message
    @Published var doesEntityConflictExists = false
    ///Used for the error message
    @Published var editingSomething = false
    
    @Published var overlapping = false

    @Published var locationIsEmpty = false
    
    @Published var resetFilterActivity = false
    
    @Published var resetFilterActivityChangingLocation = false
    
    @Published var filteredListIndex = 0

    @Published var cardIsExpanded: Bool = false

    @Published var isChangingScope: Bool = false
    
    
    @Published var filtersApplied: Bool = false
    @Published var isPriority: Bool = false
    @Published var isMainteneance: Bool = false

    
    init(){
        manageSectionAlert = nil
        calendarSectionAlert = nil
    }
    
}

///A structure that holds the data to be displayed on the AlertView
struct Alert{
    ///The title that will be shown on the AlertView
    var title: String = AlertTitle.attention.rawValue
    ///The message that will be shown on the AlertView
    var message: [String]
    ///The function that will be executed when clicking on the continue button
    var onConfirmation: () -> Void
    
    var onDelete: () -> Void
    
    var doesContinueExist:Bool?
    
    var isDestructiveAction:Bool
    
    var destroyAction:Bool

}

