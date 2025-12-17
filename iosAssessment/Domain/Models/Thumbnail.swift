//
//  Thumbnail.swift
//  iosAssessment
//
//  Created by sandeep on 17/12/25.
//

import Foundation

struct Thumbnail: Decodable {
    let id: String
    let version: Int
    let domain: String
    let basePath: String
    let key: String
    let qualities: [Int]
    let aspectRatio: Int

    var imageURL: URL? {
        URL(string: "\(domain)/\(basePath)/0/\(key)")
    }
}
