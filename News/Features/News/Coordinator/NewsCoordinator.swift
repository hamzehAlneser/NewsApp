//
//  NewsCoordinator.swift
//  News
//
//  Created by Hamzeh on 21/10/2025.
//

import UIKit
import Combine

final class NewsCoordinator: BaseCoordinator {
    private var cancellables = Set<AnyCancellable>()
    
    override func start() {
        let topHeadLinesVM = HeadLinesViewModel(newsRepository: DI.shared.resolve(NewsRepositoryProtocol.self))
        
        topHeadLinesVM.articleSelected
            .sink { [weak self] index in
                guard let self else { return }
                showNewsDetail(with: index)
            }
            .store(in: &cancellables)
        
        let topHeadLinesViewController = TopHeadLinesViewController(viewModel: topHeadLinesVM)
        
        navigationController.pushViewController(topHeadLinesViewController, animated: true)
    }
    
    private func showNewsDetail(with index: Int) {
        let detailViewModel = NewsDetailsViewModel(articleIndex: index, newsRepository: DI.shared.resolve(NewsRepositoryProtocol.self))
        let detailViewController = NewsDetailsViewController(viewModel: detailViewModel)
        navigationController.pushViewController(detailViewController, animated: true)
    }
}
