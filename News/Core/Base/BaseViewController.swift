//
//  BaseViewController.swift
//  News
//
//  Created by Hamzeh on 27/10/2025.
//

import UIKit
import Combine

class BaseViewController: UIViewController {
    private var loadingView: UIView?
    let indicator = UIActivityIndicatorView(style: .large)
    
    var cancellables = Set<AnyCancellable>()
}

//MARK: - Loader
extension BaseViewController {
    func showLoader() {
        guard loadingView == nil else { return }

        let overlay = UIView(frame: view.bounds)
        overlay.backgroundColor = UIColor(white: 0, alpha: 0.3) // semi-transparent black
        overlay.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        overlay.layer.cornerRadius = 8

        indicator.color = .accent
        indicator.center = overlay.center
        indicator.startAnimating()

        overlay.addSubview(indicator)
        view.addSubview(overlay)

        loadingView = overlay
    }

    func hideLoader() {
        indicator.stopAnimating()
        loadingView?.removeFromSuperview()
        loadingView = nil
    }
}

// MARK: - Error Alert
extension BaseViewController {
    func showErrorAlert(title: String = "Error", message: String) {
        let alert = UIAlertController(title: title,
                                      message: message,
                                      preferredStyle: .alert)
        
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}
