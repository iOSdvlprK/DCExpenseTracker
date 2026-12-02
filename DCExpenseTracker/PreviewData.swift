//
//  PreviewData.swift
//  DCExpenseTracker
//
//  Created by joe on 12/1/26.
//

import SwiftUI

var transactionPreviewData = Transaction(id: 1, date: "11/24/2026", institution: "Desjardins", account: "Visa Desjardins", merchant: "Apple", amount: 11.49, type: "debit", categoryId: 801, category: "Software", isPending: false, isTransfer: false, isExpense: true, isEdited: false)

var transactionListPreviewData = [Transaction](repeating: transactionPreviewData, count: 10)
