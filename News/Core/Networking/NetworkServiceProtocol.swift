//
//  NetworkServiceProtocol.swift
//  News
//
//  Created by Hamzeh on 27/10/2025.
//

import Foundation

protocol NetworkServiceProtocol {
    func request<T: Decodable>(endpoint: URL) async throws -> T
}
