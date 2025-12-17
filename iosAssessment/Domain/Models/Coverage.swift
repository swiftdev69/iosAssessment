//
//  Coverage.swift
//  iosAssessment
//
//  Created by sandeep on 17/12/25.
//

import Foundation

struct Coverage: Identifiable, Decodable {
    let id: String
    let title: String
    let language: String
    let thumbnail: Thumbnail
    let mediaType: Int
    let coverageURL: String
    let publishedAt: String
    let publishedBy: String
    let description: String
    let seoSlugWithId: String
    let backupDetails: BackupDetails?
}
