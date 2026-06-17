//
//  Participant.swift
//  SplizeBill
//
//  Created by Hanif Nur Ilham Sanjaya on 15/06/26.
//

import Foundation
import SwiftUI
import SwiftData

struct Participant: Identifiable, Hashable {
    let id = UUID()
    var name: String
    var shareAmount: Double
    
    // Auto-generates initials (e.g., "Michael" -> "MI") for our avatar circles
    var initials: String {
        String(name.prefix(2)).uppercased()
    }
}
