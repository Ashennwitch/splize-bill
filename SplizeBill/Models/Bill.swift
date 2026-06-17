//
//  Bill.swift
//  SplizeBill
//
//  Created by Hanif Nur Ilham Sanjaya on 15/06/26.
//

import Foundation

import SwiftData

// 1. The Data Model
struct Bill: Identifiable, Hashable {
    let id = UUID()
    var title: String
    var dateString: String
    var amount: Double
    var iconName: String
    var participants: [Participant] // Now uses our real Participant model!
    var isSettled: Bool = false
}
