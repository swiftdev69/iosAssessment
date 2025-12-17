//
//  CoverageGridViewModel.swift
//  iosAssessment
//
//  Created by sandeep on 17/12/25.
//

import Foundation
import Combine

final class CoverageGridViewModel: ObservableObject {
    
    @Published private(set) var coverages: [Coverage] = []
    @Published var hasError = false
    
    private let repository: CoverageRepositoryProtocol
    
    init(repository: CoverageRepositoryProtocol) {
        self.repository = repository
    }
    
    func fetchCoverage() {
        repository.fetchCoverage { [weak self] result in
            DispatchQueue.main.async {
                switch result {
                case .success(let items):
                    self?.coverages = items
                case .failure:
                    self?.hasError = true
                }
            }
        }
    }
}
