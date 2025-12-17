//
//  CoverageAPIClient.swift
//  iosAssessment
//
//  Created by sandeep on 17/12/25.
//

import Foundation

protocol CoverageAPIClientProtocol {
    func fetchCoverage(
        completion: @escaping (Result<[Coverage], Error>) -> Void
    )
}

final class CoverageAPIClient: CoverageAPIClientProtocol {
    
    private let session: URLSession
    private let endpoint: URL
    
    init(endpoint: URL, session: URLSession = .shared) {
        self.endpoint = endpoint
        self.session = session
    }
    
    func fetchCoverage(
        completion: @escaping (Result<[Coverage], Error>) -> Void
    ) {
        let request = URLRequest(url: endpoint)
        
        let task = session.dataTask(with: request) { data, response, error in
            
            if let error = error {
                completion(.failure(error))
                return
            }
            
            guard
                let response = response as? HTTPURLResponse,
                (200...299).contains(response.statusCode),
                let data = data
            else {
                completion(.failure(URLError(.badServerResponse)))
                return
            }
            
            do {
                let items = try JSONDecoder().decode([Coverage].self, from: data)
                completion(.success(items))
            } catch {
                completion(.failure(error))
            }
        }
        
        task.resume()
    }
}
