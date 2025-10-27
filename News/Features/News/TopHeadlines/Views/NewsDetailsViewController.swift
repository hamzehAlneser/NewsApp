//
//  NewsDetailsViewController.swift
//  News
//
//  Created by Hamzeh on 27/10/2025.
//

import UIKit
import Kingfisher
import Combine

final class NewsDetailsViewController: BaseViewController {
    
    // MARK: - Properties
    private let viewModel: NewsDetailsViewModel
    
    // MARK: - Views
    private let imageView = UIImageView()
    private let titleLabel = UILabel()
    private let metadataLabel = UILabel()
    private let descriptionLabel = UILabel()
    private let contentLabel = UILabel()
    
    // MARK: - Init
    init(viewModel: NewsDetailsViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }
    
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .appGrayBackground
        setupUI()
        setupConstraints()
        bindViewModel()
        viewModel.fetchArticle()
    }
    
    // MARK: - Bind ViewModel
    private func bindViewModel() {
        viewModel.$isLoading
            .receive(on: DispatchQueue.main)
            .sink { [weak self] isLoading in
                guard let self else { return }
                isLoading ? showLoader() : hideLoader()
            }
            .store(in: &cancellables)
        
        viewModel.$article
            .receive(on: DispatchQueue.main)
            .sink { [weak self] article in
                guard let self, let article else { return }
                self.configureUI(with: article)
            }
            .store(in: &cancellables)
        
        viewModel.$errorMessage
            .receive(on: DispatchQueue.main)
            .sink { [weak self] error in
                guard let self, let error, !error.isEmpty else { return }
                self.showErrorAlert(message: error)
            }
            .store(in: &cancellables)
    }
}

// MARK: - Configure UI
extension NewsDetailsViewController {
    
    private func configureUI(with article: NewsArticle) {
        if let imageURL = article.urlToImage {
            imageView.kf.setImage(with: imageURL, placeholder: UIImage(systemName: "photo"))
        } else {
            imageView.image = UIImage(systemName: "photo")
        }
        title = article.author
        titleLabel.text = article.title
        metadataLabel.text = "\(article.author ?? "Unknown") • \(formattedDate(article.publishedAt))"
        descriptionLabel.text = article.description
        contentLabel.text = article.content
    }
    
    private func formattedDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .none
        return formatter.string(from: date)
    }
}

// MARK: - Setup UI
extension NewsDetailsViewController {
    
    private func setupUI() {
        setupImageViewUI()
        setupTitleLabelUI()
        setupMetadataLabelUI()
        setupDescriptionLabelUI()
        setupContentLabelUI()
    }
    
    private func setupImageViewUI() {
        view.addSubview(imageView)
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        imageView.layer.cornerRadius = 10
        imageView.backgroundColor = .appGrayBackground
        imageView.translatesAutoresizingMaskIntoConstraints = false
    }
    
    private func setupTitleLabelUI() {
        view.addSubview(titleLabel)
        titleLabel.font = UIFont.boldSystemFont(ofSize: 22)
        titleLabel.textColor = .appSecondary
        titleLabel.numberOfLines = 0
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
    }
    
    private func setupMetadataLabelUI() {
        view.addSubview(metadataLabel)
        metadataLabel.font = UIFont.systemFont(ofSize: 14)
        metadataLabel.textColor = .appGrayText
        metadataLabel.numberOfLines = 1
        metadataLabel.translatesAutoresizingMaskIntoConstraints = false
    }
    
    private func setupDescriptionLabelUI() {
        view.addSubview(descriptionLabel)
        descriptionLabel.font = UIFont.systemFont(ofSize: 16)
        descriptionLabel.textColor = .secondary
        descriptionLabel.numberOfLines = 0
        descriptionLabel.translatesAutoresizingMaskIntoConstraints = false
    }
    
    private func setupContentLabelUI() {
        view.addSubview(contentLabel)
        contentLabel.font = UIFont.systemFont(ofSize: 16)
        contentLabel.textColor = .secondary
        contentLabel.numberOfLines = 0
        contentLabel.translatesAutoresizingMaskIntoConstraints = false
    }
}

// MARK: - Setup Constraints
extension NewsDetailsViewController {
    
    private func setupConstraints() {
        setupImageViewConstraints()
        setupTitleLabelConstraints()
        setupMetadataLabelConstraints()
        setupDescriptionLabelConstraints()
        setupContentLabelConstraints()
    }
    
    private func setupImageViewConstraints() {
        NSLayoutConstraint.activate([
            imageView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 16),
            imageView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            imageView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            imageView.heightAnchor.constraint(equalToConstant: 220)
        ])
    }
    
    private func setupTitleLabelConstraints() {
        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: imageView.bottomAnchor, constant: 16),
            titleLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            titleLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16)
        ])
    }
    
    private func setupMetadataLabelConstraints() {
        NSLayoutConstraint.activate([
            metadataLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 8),
            metadataLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            metadataLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16)
        ])
    }
    
    private func setupDescriptionLabelConstraints() {
        NSLayoutConstraint.activate([
            descriptionLabel.topAnchor.constraint(equalTo: metadataLabel.bottomAnchor, constant: 16),
            descriptionLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            descriptionLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16)
        ])
    }
    
    private func setupContentLabelConstraints() {
        NSLayoutConstraint.activate([
            contentLabel.topAnchor.constraint(equalTo: descriptionLabel.bottomAnchor, constant: 16),
            contentLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            contentLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            contentLabel.bottomAnchor.constraint(lessThanOrEqualTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -16)
        ])
    }
}
