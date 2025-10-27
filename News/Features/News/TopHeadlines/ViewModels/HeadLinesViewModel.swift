//
//  HeadLinesViewModel.swift
//  News
//
//  Created by Hamzeh on 21/10/2025.
//

import Combine

final class HeadLinesViewModel: BaseViewModel {
    @Published private(set) var articles: [NewsArticle] = []
    let articleSelected = PassthroughSubject<Int, Never>()
    
    private let newsRepository: NewsRepositoryProtocol
    
    init(newsRepository: NewsRepositoryProtocol) {
        self.newsRepository = newsRepository
    }
    
    func fetchTopHeadlines() {
        isLoading = true
        
        Task {
            do {
                let topHeadlinesResult = try await newsRepository.fetchTopHeadlines()
                await MainActor.run {
                    self.articles = topHeadlinesResult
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
    
    func didSelectArticle(index: Int) {
        articleSelected.send(index)
    }
}
