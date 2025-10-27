//
//  NewsDetailsViewModel.swift
//  News
//
//  Created by Hamzeh on 27/10/2025.
//

import Combine
import UIKit

final class NewsDetailsViewModel: BaseViewModel {
    private let newsRepository: NewsRepositoryProtocol
    
    @Published var article: NewsArticle?
    private let articleIndex: Int
    
    init(articleIndex: Int, newsRepository: NewsRepositoryProtocol) {
        self.newsRepository = newsRepository
        self.articleIndex = articleIndex
    }
    
    func fetchArticle() {
        isLoading = true
        
        Task {
            do {
                let newsDetailsResponse = try await newsRepository.fetchArticle(index: articleIndex)
                await MainActor.run {
                    self.article = newsDetailsResponse
                    self.isLoading = false
                }
            } catch {
                await MainActor.run {
                    self.isLoading = false
                    self.errorMessage = error.localizedDescription
                }
            }
        }
    }
}
