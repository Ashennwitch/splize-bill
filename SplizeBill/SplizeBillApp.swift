//
//  SplizeBillApp.swift
//  SplizeBill
//
//  Created by Hanif Nur Ilham Sanjaya on 10/06/26.
//

import SwiftUI
import SwiftData

@main
struct SplizeBillApp: App {
    @State private var store = BillStore()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(store)
        }
    }
}
