//
//  ImageCellViewModel.swift
//  iosAssessment
//
//  Created by sandeep on 17/12/25.
//

import Foundation
import UIKit
import Combine

final class ImageCellViewModel: ObservableObject {
    @Published var image: UIImage?
    @Published var hasError = false
    
    private let downloader = ImageDownloader()
    private let item: ImageItem
    
    init(item: ImageItem) {
        self.item = item
    }
    
    func load() {
        guard let url = item.thumbnail.imageURL else { return }
        
        downloader.download(url: url, key: item.id) { [weak self] result in
            DispatchQueue.main.async {
                switch result {
                case .success(let img):
                    self?.image = img
                case .failure:
                    self?.hasError = true
                }
            }
        }
    }
    
    func cancel() {
        downloader.cancel(key: item.id)
    }
}
