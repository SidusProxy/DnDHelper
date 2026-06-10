//
//  CustomTypes.swift
//  DnDHelper
//
//  Created by Gianluca Annina on 10/06/26.
//

import Foundation

///A custom protocol that ensures that the object
///is *Observable, Identifiable* and that
///has a list of *Identifiable and Equatable* objects and
///has a selectedIndex variable
protocol ObjectProtocol: ObservableObject, Identifiable{
    associatedtype elementType: ElementProtocol
    var list: [elementType] {get set}
    var selectedIndex: Int {get set}
    func fetchData() async throws
    func sendData() async throws
    func deleteData() async throws
    func pushData() async throws
    func getSelectedElement() -> elementType?
    func saveNewElement(_: elementType)
    func editElement(_: elementType)
}


/// A protocol to ensures that an element has an empty init() and an isEmpty variable
protocol ElementProtocol: Identifiable, Equatable{
    ///Needed to create a new empty element
    init()
    ///Needed to automatically switch in editing mode the manage section when an element was just created
    var isNewlyCreated: Bool {get set}
    ///Needed to filter elements in the search of the list
    var name: String {get set}
    
}
