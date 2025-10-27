//
//  NewsResponse.swift
//  News
//
//  Created by Hamzeh on 21/10/2025.
//

import Foundation

// MARK: - News Response
struct NewsResponse: Decodable {
    let status: String
    let totalResults: Int
    let articles: [NewsArticle]
}

// MARK: - News Article
struct NewsArticle: Decodable {
    let author: String?
    let title: String
    let description: String?
    let url: URL
    let urlToImage: URL?
    let publishedAt: Date
    let content: String?
}
