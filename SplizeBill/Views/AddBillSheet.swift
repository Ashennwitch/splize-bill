//
//  AddBillSheet.swift
//  SplizeBill
//
//  Created by Hanif Nur Ilham Sanjaya on 10/06/26.
//

import SwiftUI

struct AddBillSheet: View {
    // Environment property to dismiss the sheet programmatically
    @Environment(\.dismiss) var dismiss
    
    // Grab the central store
    @Environment(BillStore.self) private var store
        
    // Use a Binding just to trigger the navigation on the parent screen
    @Binding var activeBillToSplit: Bill?
    
    // A function the parent provides to handle the completed form
    // Two separate actions
    // var onSaveDraft: (Bill) -> Void
    // var onNext: (Bill) -> Void
    
    // 1. Local State variables for form inputs
    @State private var title: String = ""
    @State private var amountString: String = ""
    
    var body: some View {
        NavigationStack {
            VStack {
                ScrollView {
                    VStack(alignment: .leading, spacing: 24) {
                        
                        // TITLE INPUT FIELD
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Title")
                                .font(.body)
                                .foregroundColor(.primary)
                            
                            TextField("", text: $title, prompt: Text("Dinner, Groceries...").foregroundColor(.gray))
                                .font(.body)
                                .padding()
                                .background(Color(.systemBackground))
                                .cornerRadius(8)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 8)
                                        .stroke(Color.gray, lineWidth: 1)
                                )
                        }
                        
                        // TOTAL AMOUNT INPUT FIELD
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Total Amount")
                                .font(.body)
                                .foregroundColor(.primary)
                            
                            HStack {
                                Text("$")
                                    .font(.body)
                                    .foregroundColor(.secondary)
                                
                                TextField("", text: $amountString, prompt: Text("0.00").foregroundColor(.gray))
                                    .font(.body)
                                    .keyboardType(.decimalPad)
                                    .multilineTextAlignment(.trailing)
                            }
                            .padding()
                            .background(Color(.systemBackground))
                            .cornerRadius(8)
                            .overlay(
                                RoundedRectangle(cornerRadius: 8)
                                    .stroke(Color.gray, lineWidth: 1)
                            )
                        }
                    }
                    .padding()
                }
                
                // STICKY ACTION BUTTON
                Button(action: {
                    let newBill = Bill(
                        title: title.isEmpty ? "New Bill" : title,
                        dateString: "Today",
                        amount: Double(amountString) ?? 0.0,
                        iconName: "receipt",
                        participants: []
                    )
                    //onNext(newBill)
                    store.add(newBill)
                    activeBillToSplit = newBill
                    dismiss()
                }) {
                    Text("Next: Split Details")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 4)
                }
                .buttonStyle(.borderedProminent)
                .controlSize(.large)
                .padding()
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("New Bill")
            .navigationBarTitleDisplayMode(.inline)
            
            // NAVIGATION ACTIONS
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") {
                        let newBill = Bill(title: title.isEmpty ? "New Bill" : title, dateString: "Today", amount: Double(amountString) ?? 0.0, iconName: "receipt", participants: [])
                        
                        //onSaveDraft(newBill)
                        store.add(newBill)
                        dismiss()
                    }
                    .fontWeight(.bold)
                    .disabled(title.isEmpty || amountString.isEmpty)
                }
            }
        }
    }
}

#Preview {
    AddBillSheet(activeBillToSplit: .constant(nil))
        .environment(BillStore()) // Injecting the store for the preview
}
