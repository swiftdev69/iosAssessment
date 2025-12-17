//
//  CoverageImageCell.swift
//  iosAssessment
//
//  Created by sandeep on 17/12/25.
//

import SwiftUI

struct CoverageImageCell: View {
    
    let coverage: Coverage
    @StateObject private var vm: ImageCellViewModel
    
    init(coverage: Coverage) {
        self.coverage = coverage
        _vm = StateObject(
            wrappedValue: ImageCellViewModel(
                item: ImageItem(
                    id: coverage.id,
                    thumbnail: coverage.thumbnail
                )
            )
        )
    }
    
    var body: some View {
        ZStack {
            if let image = vm.image {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFill()
            } else if vm.hasError {
                Color.red.opacity(0.2)
            } else {
                Color.gray.opacity(0.15)
            }
        }
        .aspectRatio(1, contentMode: .fit)
        .clipped()
        .onAppear { vm.load() }
        .onDisappear { vm.cancel() }
    }
}

