//
//  FinTrackerApp.swift
//  FinTracker
//
//  Created by Ramazan Zypayev on 3/16/26.
//

import SwiftUI

@main
struct FinTrackerApp: App {
    @State var tasks = [TaskItem(title: "Go to the store"), TaskItem(title: "Go to the store"), TaskItem(title: "Go to the store")]
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
