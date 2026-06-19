//
//  BillRowView.swift
//  SplizeBill
//
//  Created by Hanif Nur Ilham Sanjaya on 15/06/26.
//

import SwiftUI

struct BillRowView: View {
    let bill: Bill
    
    var body: some View {
        HStack(spacing: 16) {
            // 1. Leading Icon
            ZStack {
                Circle()
                    .fill(Color.blue.opacity(0.1))
                    .frame(width: 48, height: 48)
                Image(systemName: bill.iconName)
                    .foregroundColor(.blue)
                    .font(.title3)
            }
            
            // 2. Middle Text (Title & Date)
            VStack(alignment: .leading, spacing: 4) {
                Text(bill.title)
                    .font(.headline)
                Text(bill.dateString)
                    .font(.subheadline)
                    .foregroundColor(.primary)
            }
            
            Spacer()
            
            // 3. Trailing Stack (Amount & Avatars/Checkmark)
            VStack(alignment: .trailing, spacing: 6) {
                HStack {
                    // Show checkmark if settled
                    if bill.isSettled {
                        Image(systemName: "checkmark.circle.fill")
                            .foregroundColor(.green)
                    }
                    Text("$\(String(format: "%.2f", bill.amount))")
                        .font(.headline)
                }
                
                // ALWAYS show the avatars if there are participants
                if !bill.participants.isEmpty {
                    HStack(spacing: -8) {
                        ForEach(bill.participants) { person in
                            Text(person.initials)
                                .font(.system(size: 10, weight: .bold))
                                .foregroundColor(.white)
                                .frame(width: 24, height: 24)
                                .background(Color.gray)
                                .clipShape(Circle())
                                .overlay(Circle().stroke(Color.white, lineWidth: 1.5))
                        }
                    }
                } else {
                    // Fallback text if it's an active bill with nobody added yet
                    Text("No split yet")
                        .font(.caption2)
                        .foregroundColor(.secondary)
                }
            }
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    //BillRowView()
}
