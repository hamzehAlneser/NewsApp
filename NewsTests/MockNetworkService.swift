//
//  MockNetworkService.swift
//  News
//
//  Created by Hamzeh on 27/10/2025.
//
@testable import News
import Foundation

final class MockNetworkService: NetworkServiceProtocol {
    var shouldReturnError = false
    
    func request<T: Decodable>(endpoint: URL) async throws -> T {
        if shouldReturnError {
            throw URLError(.badServerResponse)
        } else {
            let article = NewsArticle(
                author: "John Doe",
                title: "Test Article",
                description: "This is a test article",
                url: URL(string: "https://example.com")!,
                urlToImage: nil,
                publishedAt: Date(),
                content: "Test content"
            )
            
            let response = NewsResponse(status: "200", totalResults: 1, articles: [article])
            
            guard let result = response as? T else {
                throw URLError(.cannotParseResponse)
            }
            
            return result
        }
    }
}
