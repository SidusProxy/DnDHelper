//
//  DnDHelperApp.swift
//  DnDHelper
//
//  Created by Gianluca Annina on 09/06/26.
//

import SwiftUI
import SwiftData

@main
struct DnDHelperApp: App {
    var sharedModelContainer: ModelContainer = {
        let schema = Schema([
            Item.self,
            Character.self
        ])
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)

        do {
            return try ModelContainer(for: schema, configurations: [modelConfiguration])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()
    @StateObject var settings = Settings()

    var body: some Scene {
        WindowGroup {
            MainView()
                .environmentObject(settings)
#if os(iOS)
                .statusBar(hidden: true)
#endif
                .preferredColorScheme(.light)
#if os(macOS)
                .onAppear{
                    DispatchQueue.main.async{
                        
                        NSApplication.shared.windows.last?.toggleFullScreen(true)
                        NSApplication.shared.windows.last?.standardWindowButton(.zoomButton)?.isEnabled = false
                        
                    }
                    
                }
#endif
            
        }
        .modelContainer(sharedModelContainer)
    }
}
