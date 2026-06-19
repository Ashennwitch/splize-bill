//
//  BillStore.swift
//  SplizeBill
//
//  Created by Hanif Nur Ilham Sanjaya on 15/06/26.
//

import Foundation
import SwiftUI

@Observable
class BillStore {
    var bills: [Bill] = []
    
    // Helper function to add a new bill to the top of the list
    func add(_ bill: Bill) {
        bills.insert(bill, at: 0)
    }
    
    // Helper function to find and overwrite an existing bill when we finish splitting it
    func update(_ updatedBill: Bill) {
        if let index = bills.firstIndex(where: { $0.id == updatedBill.id }) {
            bills[index] = updatedBill
        }
    }
    
    func delete(_ bill: Bill) {
        bills.removeAll() { $0.id == bill.id }
    }
}
