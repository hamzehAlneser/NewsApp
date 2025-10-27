//
//  AppCoordinator.swift
//  News
//
//  Created by Hamzeh on 21/10/2025.
//

import UIKit

final class AppCoordinator: BaseCoordinator {
    
    override init(navigationController: UINavigationController) {
        super.init(navigationController: navigationController)
        registerDependencies()
    }
    
    override func start() {
        let newsCoordinator = NewsCoordinator(navigationController: navigationController)
        addChild(newsCoordinator)
        newsCoordinator.start()
    }
}

//MARK: - Register Dependencies
extension AppCoordinator {
    private func registerDependencies() {
        DI.shared.register(NetworkServiceProtocol.self) {
            NetworkService()
        }
        
        DI.shared.register(NewsRepositoryProtocol.self) {
            NewsRepository(networkService: DI.shared.resolve(NetworkServiceProtocol.self))
        }
    }
}
