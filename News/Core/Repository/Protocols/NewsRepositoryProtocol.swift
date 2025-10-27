//
//  NewsRepositoryProtocol.swift
//  News
//
//  Created by Hamzeh on 27/10/2025.
//

protocol NewsRepositoryProtocol: AnyObject {
    func fetchTopHeadlines() async throws -> [NewsArticle]
    func fetchArticle(index: Int) async throws -> NewsArticle
}
