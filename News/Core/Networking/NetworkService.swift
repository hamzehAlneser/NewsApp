//
//  NetworkService.swift
//  News
//
//  Created by Hamzeh on 21/10/2025.
//

import Foundation
import Combine

final class NetworkService: NetworkServiceProtocol {
    func request<T: Decodable>(endpoint: URL) async throws -> T {
        let (data, response) = try await URLSession.shared.data(from: endpoint)
            
        guard let httpResponse = response as? HTTPURLResponse,
              httpResponse.statusCode != 404,
              httpResponse.statusCode >= 200,
              httpResponse.statusCode <= 300
        else { throw URLError(.badServerResponse) }
        
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        
        return try decoder.decode(T.self, from: data)
    }
}
