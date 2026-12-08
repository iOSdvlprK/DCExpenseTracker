//
//  TransactionDetailRow.swift
//  DCExpenseTracker
//
//  Created by joe on 12/8/26.
//

import SwiftUI
import SwiftUIFontIcon

struct TransactionDetailRow: View {
    var icon: FontAwesomeCode
    var title: String
    var text: String
    
    var body: some View {
        HStack(spacing: 12) {
            // MARK: Icon
            FontIcon.text(.awesome5Solid(code: icon), fontsize: 24, color: Color.icon)
                .frame(width: 32, height: 32)
            
            VStack(alignment: .leading, spacing: 6) {
                // MARK: Title
                Text(title)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                
                // MARK: Text
                Text(text)
                    .lineLimit(1)
            }
        }
        .padding(.vertical, 8)
    }
}

#Preview {
    TransactionDetailRow(icon: .store, title: "Merchant", text: "Apple")
}
