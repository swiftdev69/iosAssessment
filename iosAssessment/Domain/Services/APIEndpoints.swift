//
//  APIEndpoints.swift
//  iosAssessment
//
//  Created by sandeep on 17/12/25.
//

import Foundation

enum APIEndpoints {
    
    static let baseURL = "https://acharyaprashant.org/api/v2"
    
    enum Coverage {
        static func mediaCoverages(limit: Int) -> URL {
            URL(string: "\(baseURL)/content/misc/media-coverages?limit=\(limit)")!
        }
    }
}

