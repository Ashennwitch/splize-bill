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
                    .foregroundColor(.secondary)
            }
            
            Spacer()
            
            // 3. Trailing Stack (Amount & Avatars/Checkmark)
            VStack(alignment: .trailing, spacing: 6) {
                Text("$\(String(format: "%.2f", bill.amount))")
                    .font(.headline)
                
                if bill.isSettled {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundColor(.green)
                } else {
                    // Avatar Group Simulator
                    HStack(spacing: -8) {
                        ForEach(bill.participants) { person in
                            Text(person.initials) // Uses our new computed property!
                                .font(.system(size: 10, weight: .bold))
                                .foregroundColor(.white)
                                .frame(width: 24, height: 24)
                                .background(Color.gray)
                                .clipShape(Circle())
                                .overlay(Circle().stroke(Color.white, lineWidth: 1.5))
                        }
                    }
                }
            }
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    //BillRowView()
}
