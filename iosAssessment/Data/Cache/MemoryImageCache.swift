//
//  MemoryImageCache.swift
//  iosAssessment
//
//  Created by sandeep on 17/12/25.
//

import Foundation
import UIKit

final class MemoryImageCache {
    static let shared = MemoryImageCache()
    private let cache = NSCache<NSString, UIImage>()
    
    func get(_ key: String) -> UIImage? {
        cache.object(forKey: key as NSString)
    }
    
    func set(_ image: UIImage, for key: String) {
        cache.setObject(image, forKey: key as NSString)
    }
}
