//
//  Coordinator.swift
//  News
//
//  Created by Hamzeh on 21/10/2025.
//
import UIKit

protocol Coordinator: AnyObject {
    var navigationController: UINavigationController { get set }
    var childCoordinators: [Coordinator] { get set }
    func start()
}
