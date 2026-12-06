import SwiftUI
import SwiftUICharts

struct ContentView: View {
    var demoData: [Double] = [8, 2, 4, 6, 12, 9, 2]
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    Text("Overview")
                        .font(.title2.weight(.bold))
                    
                    CardView {
                        VStack {
                            ChartLabel("$900", type: .title)
                            
                            LineChart()
                                .chartLineBackground(ColorGradient(Color.icon.opacity(0.5), Color.icon.opacity(0.02)))
                                .chartLineMarks(false)
                        }
                        .background(Color(.systemBackground))
                    }
                    .chartData(demoData)
                    .chartStyle(
                        ChartStyle(
                            backgroundColor: Color(.systemBackground),
                            foregroundColor: ColorGradient(Color.icon.opacity(0.4), Color.icon)
                        )
                    )
                    .frame(height: 300)
                    
                    RecentTransactionList()
                }
                .padding()
                .frame(maxWidth: .infinity)
            }
            .background(Color.background)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem {
                    Image(systemName: "bell.badge")
                        .symbolRenderingMode(.palette)
                        .foregroundStyle(Color.icon, .primary)
                }
            }
        }
    }
}

#Preview {
    let transactionListVM: TransactionListViewModel = {
        let transactionListVM = TransactionListViewModel()
        transactionListVM.transactions = transactionListPreviewData
        return transactionListVM
    }()
    
    ContentView()
        .environmentObject(transactionListVM)
}
