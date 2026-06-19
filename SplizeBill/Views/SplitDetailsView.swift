//
//  SplitDetailsView.swift
//  SplizeBill
//
//  Created by Hanif Nur Ilham Sanjaya on 15/06/26.
//

import SwiftUI

struct SplitDetailsView: View {
    @Environment(\.dismiss) var dismiss
    
    @Environment(BillStore.self) private var store
    
    let bill: Bill
    // var onSave: (Bill) -> Void
    
    // 1. Local State: The people splitting this bill
    @State private var participants: [Participant] = [] // Start empty
    
    // 2. Derived State: The Math
    var allocatedAmount: Double {
        participants.reduce(0) { total, person in total + person.shareAmount }
    }
    
    var remainingAmount: Double {
        bill.amount - allocatedAmount
    }
    
    var isFullySplit: Bool {
        // Small tolerance for floating-point math rounding issues
        abs(remainingAmount) < 0.01
    }
    
    var body: some View {
        VStack(spacing: 0) {
            // --- STICKY HEADER ---
            VStack(spacing: 8) {
                Text("Total Bill: $\(String(format: "%.2f", bill.amount))")
                    .font(.headline)
                    .foregroundColor(.secondary)
                    .lineLimit(1)
                    .minimumScaleFactor(0.6)
                    .accessibilityLabel("Total Bill: \(String(format: "%.2f", bill.amount)) dollars")
                
                Text("$\(String(format: "%.2f", abs(remainingAmount)))")
                    .font(.system(size: 40, weight: .bold, design: .rounded))
                    .foregroundColor(.primary)
                    .lineLimit(1)
                    .minimumScaleFactor(0.4)
                    .accessibilityLabel("\(String(format: "%.2f", abs(remainingAmount))) dollars")
                
                HStack(spacing: 6) {
                    Image(systemName: isFullySplit ? "checkmark.circle.fill" : (remainingAmount < 0 ? "exclamationmark.triangle.fill" : "arrow.triangle.2.circlepath"))
                    // Color applies ONLY to the image
                        .foregroundColor(isFullySplit ? .green : (remainingAmount < 0 ? .red : .secondary))
                    
                    Text(isFullySplit ? "All set!" : (remainingAmount < 0 ? "Over-allocated" : "Remaining to split"))
                        .font(.subheadline)
                        .fontWeight(.semibold)
                        .foregroundColor(.primary) // Text remains high-contrast
                        .lineLimit(1)
                        .minimumScaleFactor(0.8)
                }
                // Group the icon and text together so VoiceOver reads it cleanly
                .accessibilityElement(children: .combine)
            }
            .frame(maxWidth: .infinity)
            .padding()
            .background(Color(.systemBackground))
            .shadow(color: Color.black.opacity(0.05), radius: 5, y: 5)
            .zIndex(1) // Keeps shadow over the list
            
            // --- PARTICIPANT LIST ---
            List {
                // Notice the '$' prefix. This passes a BINDING to each row,
                // allowing the sliders to edit the main array directly!
                ForEach($participants) { $person in
                    VStack(alignment: .leading) {
                        HStack {
                            Image(systemName: "person.circle.fill")
                                .foregroundColor(.gray)
                                .font(.title2)
                            TextField("Name", text: $person.name).font(.headline)
                            Spacer()
                            Text("$\(String(format: "%.2f", person.shareAmount))")
                                .bold()
                                .lineLimit(1)
                                .minimumScaleFactor(0.4)
                                .accessibilityLabel("\(String(format: "%.2f", person.shareAmount)) dollars")
                        }
                        
                        // The interactive slider
                        Slider(value: $person.shareAmount, in: 0...bill.amount)
                            .tint(.blue)
                    }
                    .padding(.vertical, 4)
                }
                
                // ADD FRIEND BUTTON
                Button(action: {
                    addFriendAndSplitEvenly()
                }) {
                    HStack {
                        Image(systemName: "plus.circle.fill")
                        Text("Add Participant")
                    }
                    .foregroundColor(.blue)
                }
            }
            .listStyle(.insetGrouped)
            
            // --- FINAL SAVE BUTTON ---
            Button(action: {
                // 1. Make a mutable copy of the current bill
                var finalizedBill = bill
                
                // 2. Attach our modified participants and mark it complete
                finalizedBill.participants = participants
                finalizedBill.isSettled = true
                
                // 3. Send it back up the chain
                //onSave(finalizedBill)
                
                store.update(finalizedBill)
                
                // 4. Pop the view off the navigation stack
                dismiss()
            }) {
                Text(bill.isSettled ? "Update Split" : "Finalize Split")
                    .font(.headline)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(isFullySplit ? Color.blue : Color.gray)
                    .cornerRadius(12)
            }
            .padding()
            .disabled(!isFullySplit) // Prevents saving if math is wrong!
        }
        .navigationTitle("Assign Shares")
        .navigationBarTitleDisplayMode(.inline)
        .background(Color(.systemGroupedBackground))
        .onAppear {
            if bill.participants.isEmpty {
                participants = [Participant(name: "Me", shareAmount: 0)]
            } else {
                participants = bill.participants
            }
        }
    }
    
    // Helper function
    private func addFriendAndSplitEvenly() {
        let newPerson = Participant(name: "Friend \(participants.count)", shareAmount: 0)
        participants.append(newPerson)
        
        let evenShare = bill.amount / Double(participants.count)
        
        // Loop through and update everyone's share
        for i in 0..<participants.count {
            participants[i].shareAmount = evenShare
        }
    }
}

#Preview {
    SplitDetailsView(bill: Bill(title: "Dinner", dateString: "Today", amount: 100.0, iconName: "receipt", participants: []))
        .environment(BillStore()) // Injecting the store for the preview
}
