//
//  BaseViewModel.swift
//  News
//
//  Created by Hamzeh on 27/10/2025.
//

import Combine

class BaseViewModel {
    @Published var isLoading = false
    @Published var errorMessage: String?
}
