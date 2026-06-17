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
    // 2. The State (Feeding the UI)
    @State private var bills: [Bill] = [
        
    ]
    
    // Computed properties to easily split our data for the UI
    var activeBills: [Bill] {
        bills.filter { !$0.isSettled }
    }
    
    var settledBills: [Bill] {
        bills.filter { $0.isSettled }
    }
    
    var body: some View {
        NavigationStack {
            List {
                // ACTIVE BILLS SECTION
                Section {
                    ForEach(activeBills) { bill in
                        // 💡 Wrap the row in a Button to trigger navigation
                        Button(action: {
                            activeBillToSplit = bill
                        }) {
                            BillRowView(bill: bill)
                        }
                        .buttonStyle(.plain) // 💡 Prevents the whole row from turning standard button-blue
                    }
                }
                
                // SETTLED BILLS SECTION
                Section {
                    ForEach(settledBills) { bill in
                        BillRowView(bill: bill)
                    }
                } header: {
                    Text("Settled")
                        .font(.subheadline)
                        .foregroundColor(.primary)
                        .accessibilityAddTraits(.isHeader)
                }
            }
            .listStyle(.insetGrouped) // Gives us that nice card-like background
            .sheet(isPresented: $isShowingAddBill) {
                AddBillSheet(
                    onSaveDraft: { newBill in
                        bills.insert(newBill, at: 0)
                        // Notice there is no navigation push here!
                    },
                    onNext: { newBill in
                        bills.insert(newBill, at: 0)
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                            activeBillToSplit = newBill
                        }
                    }
                )
            }
            .navigationDestination(item: $activeBillToSplit) { billToSplit in
                SplitDetailsView(bill: billToSplit) { finalizedBill in
                    // When Screen 3 says "Save", we find the bill in our array...
                    if let index = bills.firstIndex(where: { $0.id == finalizedBill.id }) {
                        // ...and overwrite it with the finished math!
                        bills[index] = finalizedBill
                    }
                }
            }
            .navigationTitle("Recent Bills")
            .toolbar {
                // Top Right Plus Button
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {
                        isShowingAddBill = true // 💡 Triggers the modal sheet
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
