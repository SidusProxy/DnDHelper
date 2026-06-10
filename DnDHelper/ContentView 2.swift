//
//  ContentView.swift
//  DnDHelper
//
//  Created by Gianluca Annina on 09/06/26.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @Environment(\.modelContext) private var modelContext
    @Query private var items: [Item]

    var body: some View {
        NavigationSplitView {
            List {
                ForEach(items) { item in
                    NavigationLink {
                        
                        Text("Item at \(item.name)")
                    } label: {
                        Button(action: deleteItem) {
                            Label("Add Item", systemImage: "plus")
                        }
                    }
                }
                .onDelete(perform: deleteItems)
            }
            .navigationSplitViewColumnWidth(min: 180, ideal: 200)
            .toolbar {
                ToolbarItem {
                    Button(action: addItem) {
                        Label("Add Item", systemImage: "plus")
                    }
                }
                ToolbarItem {
                    Button(action: addItem) {
                        Label("Delete Item", systemImage: "trash")
                    }
                }
            }
        } detail: {
            Text("Select an item")
        }
    }

    private func addItem() {
        withAnimation {
            let newItem = Item(name: "test", quantityNumerical: 0, quantityWeight: "1", itemDescription: "", link: "", type: .artefact, equippedBy: [], equipmentType: .armor)
            modelContext.insert(newItem)
        }
    }

    private func deleteItems(offsets: IndexSet) {
        withAnimation {
            for index in offsets {
                modelContext.delete(items[index])
            }
        }
    }
    private func deleteItem() {
        withAnimation {
            
        }
    }
}

#Preview {
    ContentView()
        .modelContainer(for: Item.self, inMemory: true)
}
