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
    
    // A function the parent provides to handle the completed form
    // 💡 Two separate actions
    var onSaveDraft: (Bill) -> Void
    var onNext: (Bill) -> Void
    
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
                            
                            TextField("Dinner, Groceries...", text: $title)
                                .padding()
                                .background(Color(.systemBackground))
                                .cornerRadius(8)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 8)
                                        .stroke(Color.gray.opacity(0.4), lineWidth: 1)
                                )
                        }
                        
                        // TOTAL AMOUNT INPUT FIELD
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Total Amount")
                                .font(.body)
                                .foregroundColor(.primary)
                            
                            HStack {
                                Text("$").foregroundColor(.secondary)
                                TextField("0.00", text: $amountString)
                                    .keyboardType(.decimalPad)
                                    .multilineTextAlignment(.trailing)
                            }
                            .padding()
                            .background(Color(.systemBackground))
                            .cornerRadius(8)
                            .overlay(
                                RoundedRectangle(cornerRadius: 8)
                                    .stroke(Color.gray.opacity(0.4), lineWidth: 1)
                            )
                        }
                    }
                    .padding()
                }
                
                // STICKY ACTION BUTTON
                Button(action: {
                    // 1. Package the form data into a real Bill object
                    let newBill = Bill(
                        title: title.isEmpty ? "New Bill" : title,
                        dateString: "Today",
                        amount: Double(amountString) ?? 0.0,
                        iconName: "receipt",
                        participants: []
                    )
                    
                    // 2. Send it back to the Dashboard
                    onNext(newBill)
                    
                    // 3. Close the modal sheet
                    dismiss()
                }) {
                    Text("Next: Split Details")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .cornerRadius(12)
                }
                .padding()
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("New Bill")
            .navigationBarTitleDisplayMode(.inline)
            
            // NAVIGATION ACTIONS
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss() // Close sheet without saving
                    }
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") {
                        let newBill = Bill(title: title.isEmpty ? "New Bill" : title, dateString: "Today", amount: Double(amountString) ?? 0.0, iconName: "receipt", participants: [])
                        
                        onSaveDraft(newBill) // 💡 Saves but does NOT navigate
                        dismiss()
                    }
                    .fontWeight(.bold)
                    .disabled(title.isEmpty || amountString.isEmpty) // Disable if fields are blank
                }
            }
        }
    }
}

#Preview {
    AddBillSheet(
        onSaveDraft: { _ in
            // Dummy closure for saving a draft
        },
        onNext: { _ in
            // Dummy closure for moving to the next screen
        }
    )
}
