//
//  HeadLinesViewModelTests.swift
//  News
//
//  Created by Hamzeh on 27/10/2025.
//

import XCTest
import Combine
@testable import News

final class HeadLinesViewModelTests: XCTestCase {
    var viewModel: HeadLinesViewModel!
    var cancellables: Set<AnyCancellable>!
    
    override func setUp() {
        super.setUp()
        let mockService = MockNetworkService()
        let repository = MockNewsRepository(networkService: mockService)
        viewModel = HeadLinesViewModel(newsRepository: repository)
        cancellables = []
    }
    
    override func tearDown() {
        viewModel = nil
        cancellables = nil
        super.tearDown()
    }
    
    func testFetchTopHeadlinesSuccess() {
        let expectation = XCTestExpectation(description: "Fetch articles successfully")
        
        viewModel.$articles
            .sink { articles in
                if !articles.isEmpty {
                    XCTAssertEqual(articles.count, 1)
                    XCTAssertEqual(articles.first?.title, "Test Article")
                    expectation.fulfill()
                }
            }
            .store(in: &cancellables)
        
        viewModel.fetchTopHeadlines()
        
        wait(for: [expectation], timeout: 2)
    }
    
    func testFetchTopHeadlinesFailure() {
        let expectation = XCTestExpectation(description: "Handle fetch error")

        let failingService = MockNetworkService()
        failingService.shouldReturnError = true
        let failingRepository = MockNewsRepository(networkService: failingService)

        let failingViewModel = HeadLinesViewModel(newsRepository: failingRepository)
        
        var cancellables = Set<AnyCancellable>()
        
        failingViewModel.$errorMessage
            .sink { error in
                if let error = error {
                    XCTAssertFalse(error.isEmpty)
                    expectation.fulfill()
                }
            }
            .store(in: &cancellables)
        
        failingViewModel.fetchTopHeadlines()
        
        wait(for: [expectation], timeout: 2)
    }
}
