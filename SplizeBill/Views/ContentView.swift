//
//  ContentView.swift
//  SplizeBill
//
//  Created by Hanif Nur Ilham Sanjaya on 10/06/26.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @State private var isShowingAddBill = false
    @State private var activeBillToSplit: Bill? // Holds the data for the next screen
    
    // Read the data from the global store instead of local @State
    @Environment(BillStore.self) private var store
    
    // 2. The State (Feeding the UI)
    //@State private var bills: [Bill] = [
    
    //]
    
    // Computed properties to easily split data for the UI
    var activeBills: [Bill] {
        store.bills.filter { !$0.isSettled }
    }
    
    var settledBills: [Bill] {
        store.bills.filter { $0.isSettled }
    }
    
    var body: some View {
        NavigationStack {
            List {
                // ACTIVE BILLS SECTION
                Section {
                    ForEach(activeBills) { bill in
                        Button(action: {
                            activeBillToSplit = bill
                        }) {
                            BillRowView(bill: bill)
                        }
                        .buttonStyle(.plain)
                        .swipeActions(edge: .trailing, allowsFullSwipe: true) {
                            Button(role: .destructive) {
                                store.delete(bill)
                            } label: {
                                Label("Delete", systemImage: "trash")
                            }
                        }
                    }
                }
                
                // SETTLED BILLS SECTION
                Section {
                    ForEach(settledBills) { bill in
                        Button(action: {activeBillToSplit = bill}) {
                            BillRowView(bill: bill)
                        }
                        .buttonStyle(.plain)
                        .swipeActions(edge: .trailing, allowsFullSwipe: true) {
                            Button(role: .destructive) {
                                store.delete(bill)
                            } label: {
                                Label("Delete", systemImage: "trash")
                            }
                        }
                    }
                    
                } header: {
                    Text("Settled")
                        .font(.subheadline)
                        .foregroundColor(.primary)
                        .accessibilityAddTraits(.isHeader)
                }
            }
            .listStyle(.insetGrouped) // Gives nice card-like background
            .sheet(isPresented: $isShowingAddBill) {
                AddBillSheet(activeBillToSplit: $activeBillToSplit)
            }
            .navigationDestination(item: $activeBillToSplit) { billToSplit in
                SplitDetailsView(bill: billToSplit)
            }
            .navigationTitle("Recent Bills")
            .toolbar {
                // Top Right Plus Button
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {
                        isShowingAddBill = true // Triggers the modal sheet
                    }) {
                        Image(systemName: "plus.circle.fill")
                            .font(.title2)
                    }
                }
            }
        }
    }
}



#Preview {
    ContentView()
}
