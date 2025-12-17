//
//  ImageDownloader.swift
//  iosAssessment
//
//  Created by sandeep on 17/12/25.
//

import Foundation
import UIKit

protocol ImageDownloaderProtocol {
    func download(
        url: URL,
        key: String,
        completion: @escaping (Result<UIImage, Error>) -> Void
    )
    
    func cancel(key: String)
}

final class ImageDownloader: ImageDownloaderProtocol {
    
    private let session: URLSession
    private var runningTasks: [String: URLSessionDataTask] = [:]
    private let lock = NSLock()
    
    init(session: URLSession = .shared) {
        self.session = session
    }
    
    func download(
        url: URL,
        key: String,
        completion: @escaping (Result<UIImage, Error>) -> Void
    ) {
        // Memory Cache
        if let image = MemoryImageCache.shared.get(key) {
            completion(.success(image))
            return
        }
        
        // Disk Cache 
        if let image = DiskImageCache.shared.get(key) {
            MemoryImageCache.shared.set(image, for: key)
            completion(.success(image))
            return
        }
        
        // Network
        let request = URLRequest(url: url)
        
        let task = session.dataTask(with: request) { [weak self] data, _, error in
            self?.removeTask(for: key)
            
            if let error = error as NSError?, error.code == NSURLErrorCancelled {
                return
            }
            
            if let error = error {
                completion(.failure(error))
                return
            }
            
            guard
                let data = data,
                let image = UIImage(data: data)
            else {
                completion(.failure(URLError(.cannotDecodeContentData)))
                return
            }
            
            MemoryImageCache.shared.set(image, for: key)
            DiskImageCache.shared.set(image, for: key)
            
            completion(.success(image))
        }
        
        store(task: task, for: key)
        task.resume()
    }
    
    func cancel(key: String) {
        lock.lock()
        runningTasks[key]?.cancel()
        runningTasks[key] = nil
        lock.unlock()
    }
    
    // MARK: - Thread Safety
    
    private func store(task: URLSessionDataTask, for key: String) {
        lock.lock()
        runningTasks[key] = task
        lock.unlock()
    }
    
    private func removeTask(for key: String) {
        lock.lock()
        runningTasks[key] = nil
        lock.unlock()
    }
}

