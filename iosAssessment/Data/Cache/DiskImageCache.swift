//
//  DiskImageCache.swift
//  iosAssessment
//
//  Created by sandeep on 17/12/25.
//

import Foundation
import UIKit

final class DiskImageCache {
    static let shared = DiskImageCache()
    
    private let directory: URL = {
        let url = FileManager.default.urls(for: .cachesDirectory, in: .userDomainMask)[0]
        return url.appendingPathComponent("ImageCache")
    }()
    
    init() {
        try? FileManager.default.createDirectory(
            at: directory,
            withIntermediateDirectories: true
        )
    }
    
    func get(_ key: String) -> UIImage? {
        let fileURL = directory.appendingPathComponent(key)
        guard let data = try? Data(contentsOf: fileURL) else { return nil }
        return UIImage(data: data)
    }
    
    func set(_ image: UIImage, for key: String) {
        let fileURL = directory.appendingPathComponent(key)
        guard let data = image.pngData() else { return }
        try? data.write(to: fileURL)
    }
}
