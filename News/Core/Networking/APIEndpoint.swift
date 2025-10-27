//
//  APIEndpoint.swift
//  News
//
//  Created by Hamzeh on 21/10/2025.
//

import Foundation

enum APIEndpoint {
    case topHeadlines
    
    var path: String {
        switch self {
        case .topHeadlines:
            return AppConstants.baseURL.rawValue + "top-headlines"
        }
    }
    
    var url: URL? {
        switch self {
        case .topHeadlines:
            guard var components = URLComponents(string: self.path) else { return nil }
            
            components.queryItems = [
                URLQueryItem(name: "country", value: "us"),
                URLQueryItem(name: "apiKey", value: AppConstants.newsAPIKey.rawValue)
            ]
            
            return components.url
        }
    }
}
