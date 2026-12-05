//
//  TransactionListViewModel.swift
//  DCExpenseTracker
//
//  Created by joe on 12/2/26.
//

import Foundation
import Combine
import Collections

typealias TransactionGroup = OrderedDictionary<String, [Transaction]>

final class TransactionListViewModel: ObservableObject {
    @Published var transactions: [Transaction] = []
    
    private var cancellables = Set<AnyCancellable>()
    
    init() {
        getTransactions1()
    }
    
    func getTransactions1() {
        // original url: https://designcode.io/data/transactions.json
        guard let url = URL(string: "https://gist.githubusercontent.com/iOSdvlprK/3fa8172685eb7be4fcd58ed5fb0d7a1b/raw/transactions.json") else {
            print("Invalid URL")
            return
        }
        
        URLSession.shared.dataTaskPublisher(for: url)
            .tryMap { (data, response) -> Data in
                guard let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 else {
                    dump(response)
                    throw URLError(.badServerResponse)
                }
                
                return data
            }
            .decode(type: [Transaction].self, decoder: JSONDecoder())
            .receive(on: DispatchQueue.main)
            .sink { completion in
                switch completion {
                case .failure(let error):
                    print("Error fetching transactions:", error.localizedDescription)
                case .finished:
                    print("Finished fetching transactions")
                }
            } receiveValue: { [weak self] result in
                self?.transactions = result
            }
            .store(in: &cancellables)
    }
    
    func getTransactions2() {
        guard let url = Bundle.main.url(forResource: "transactions", withExtension: "json") else {
            print("transactions.json is missing from the app target")
            return
        }

        do {
            let data = try Data(contentsOf: url)
            transactions = try JSONDecoder().decode([Transaction].self, from: data)
        } catch {
            print(error)
        }
    }
    
    func groupTransactionsByMonth() -> TransactionGroup {
        guard !transactions.isEmpty else { return [:] }
        
        let groupedTransactions = TransactionGroup(grouping: transactions) { $0.month }
        
        return groupedTransactions
    }
}
