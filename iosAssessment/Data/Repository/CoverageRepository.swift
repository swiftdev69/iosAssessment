//
//  CoverageRepository.swift
//  iosAssessment
//
//  Created by sandeep on 17/12/25.
//

import UIKit

protocol CoverageRepositoryProtocol {
    func fetchCoverage(
        completion: @escaping (Result<[Coverage], Error>) -> Void
    )
    
    func loadImage(
        url: URL,
        key: String,
        completion: @escaping (Result<UIImage, Error>) -> Void
    )
    
    func cancelImageLoad(key: String)
}

final class CoverageRepository: CoverageRepositoryProtocol {
    
    private let apiClient: CoverageAPIClientProtocol
    private let imageDownloader: ImageDownloaderProtocol
    
    init(
        apiClient: CoverageAPIClientProtocol,
        imageDownloader: ImageDownloaderProtocol
    ) {
        self.apiClient = apiClient
        self.imageDownloader = imageDownloader
    }
    
    func fetchCoverage(
        completion: @escaping (Result<[Coverage], Error>) -> Void
    ) {
        apiClient.fetchCoverage(completion: completion)
    }
    
    func loadImage(
        url: URL,
        key: String,
        completion: @escaping (Result<UIImage, Error>) -> Void
    ) {
        imageDownloader.download(url: url, key: key, completion: completion)
    }
    
    func cancelImageLoad(key: String) {
        imageDownloader.cancel(key: key)
    }
}

