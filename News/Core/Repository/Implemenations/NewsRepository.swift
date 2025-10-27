//
//  NewsRepository.swift
//  News
//
//  Created by Hamzeh on 21/10/2025.
//

import Foundation

final class NewsRepository: NewsRepositoryProtocol {
    private let networkService: NetworkServiceProtocol
    
    init(networkService: NetworkServiceProtocol) {
        self.networkService = networkService
    }
    
    func fetchTopHeadlines() async throws -> [NewsArticle] {
        guard let topHeadlinesURl = APIEndpoint.topHeadlines.url else { return [] }
        let headLinesResponse: NewsResponse = try await networkService.request(endpoint: topHeadlinesURl)
        return headLinesResponse.articles
    }
    
    //This is a simulation for the API to get a single article since newsapiorg doesnt provide endpoint to get specific article
    func fetchArticle(index: Int) async throws -> NewsArticle {
        let newsResponse = try await fetchTopHeadlines()
        return newsResponse[index]
    }
}
