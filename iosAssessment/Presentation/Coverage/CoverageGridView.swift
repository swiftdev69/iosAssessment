//
//  CoverageGridView.swift
//  iosAssessment
//
//  Created by sandeep on 17/12/25.
//

import SwiftUI

import SwiftUI

struct CoverageGridView: View {
    
    @StateObject private var viewModel: CoverageGridViewModel
    
    init() {
        let apiClient = CoverageAPIClient(
            endpoint: APIEndpoints.Coverage.mediaCoverages(limit: 100)
        )
        
        let repository = CoverageRepository(
            apiClient: apiClient,
            imageDownloader: ImageDownloader()
        )
        
        _viewModel = StateObject(
            wrappedValue: CoverageGridViewModel(repository: repository)
        )
    }
    
    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVGrid(
                    columns: [
                        GridItem(.adaptive(minimum: 120), spacing: 8)
                    ],
                    spacing: 8
                ) {
                    ForEach(viewModel.coverages) { coverage in
                        CoverageImageCell(coverage: coverage)
                    }
                }
                .padding(8)
            }
            .navigationTitle("Coverage")
            .navigationBarTitleDisplayMode(.inline)
            .onAppear {
                viewModel.fetchCoverage()
            }
        }
    }
}


#Preview {
    CoverageGridView()
}
