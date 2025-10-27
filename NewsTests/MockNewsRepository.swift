//
//  MockNewsRepository.swift
//  News
//
//  Created by Hamzeh on 27/10/2025.
//

@testable import News
import Foundation

final class MockNewsRepository: NewsRepositoryProtocol {
    private let networkService: NetworkServiceProtocol
    
    init(networkService: NetworkServiceProtocol) {
        self.networkService = networkService
    }
    
    func fetchTopHeadlines() async throws -> [NewsArticle] {
        let response: NewsResponse = try await networkService.request(endpoint: URL(string: "https://example.com")!)
        return response.articles
    }
    
    func fetchArticle(index: Int) async throws -> NewsArticle {
        let articles = try await fetchTopHeadlines()
        return articles[index]
    }
}
