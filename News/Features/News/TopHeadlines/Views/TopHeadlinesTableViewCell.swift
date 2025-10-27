//
//  TopHeadlinesTableViewCell.swift
//  News
//
//  Created by Hamzeh on 27/10/2025.
//

import UIKit
import Kingfisher

final class TopHeadlinesTableViewCell: UITableViewCell {
    
    static let identifier = "TopHeadlinesTableViewCell"
    
    // MARK: - Views
    
    private let cardView = UIView()
    private let thumbnailImageView = UIImageView()
    private let titleLabel = UILabel()
    private let metadataLabel = UILabel()
    
    // MARK: - Init
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        selectionStyle = .none
        backgroundColor = .clear
        setupUI()
        setupConstraints()
    }
    
    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }
    
    // MARK: - Configure

    func configure(with article: NewsArticle) {
        titleLabel.text = article.title
        metadataLabel.text = "\(article.author ?? "Unknown") • \(formattedDate(article.publishedAt))"

        if let imageURL = article.urlToImage {
            thumbnailImageView.kf.setImage(with: imageURL, placeholder: UIImage(systemName: "photo"))
        } else {
            thumbnailImageView.image = UIImage(systemName: "photo")
        }
    }

    private func formattedDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .none
        return formatter.string(from: date)
    }
}

//MARK: - Setup UI
extension TopHeadlinesTableViewCell {
    
    private func setupUI() {
        setupCardViewUI()
        setupThumbnailImageViewUI()
        setupTitleLabelUI()
        setupMetadataLabelUI()
    }

    private func setupCardViewUI() {
        contentView.addSubview(cardView)
        cardView.backgroundColor = .accent
        cardView.layer.cornerRadius = 10
        cardView.layer.masksToBounds = true
        cardView.layer.shadowColor = UIColor.black.cgColor
        cardView.layer.shadowOpacity = 0.1
        cardView.layer.shadowRadius = 4
        cardView.layer.shadowOffset = CGSize(width: 0, height: 2)
    }

    private func setupThumbnailImageViewUI() {
        cardView.addSubview(thumbnailImageView)
        thumbnailImageView.contentMode = .scaleAspectFill
        thumbnailImageView.clipsToBounds = true
        thumbnailImageView.layer.cornerRadius = 10
    }

    private func setupTitleLabelUI() {
        cardView.addSubview(titleLabel)
        titleLabel.font = UIFont.boldSystemFont(ofSize: 18)
        titleLabel.textColor = .secondary
        titleLabel.numberOfLines = 0
    }

    private func setupMetadataLabelUI() {
        cardView.addSubview(metadataLabel)
        metadataLabel.font = UIFont.systemFont(ofSize: 12)
        metadataLabel.textColor = .appGrayText
        metadataLabel.numberOfLines = 0
    }
}

// MARK: - Setup Constraints
extension TopHeadlinesTableViewCell {
    
    private func setupConstraints() {
        [cardView, thumbnailImageView, titleLabel, metadataLabel].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
        }
        
        setupCardViewConstraints()
        setupThumbnailImageViewConstraints()
        setupTitleLabelConstraints()
        setupMetadataLabelConstraints()
    }
    
    private func setupCardViewConstraints() {
        NSLayoutConstraint.activate([
            cardView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
            cardView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -8),
            cardView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            cardView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16)
        ])
    }
    
    private func setupThumbnailImageViewConstraints() {
        NSLayoutConstraint.activate([
            thumbnailImageView.topAnchor.constraint(equalTo: cardView.topAnchor),
            thumbnailImageView.leadingAnchor.constraint(equalTo: cardView.leadingAnchor),
            thumbnailImageView.trailingAnchor.constraint(equalTo: cardView.trailingAnchor),
            thumbnailImageView.heightAnchor.constraint(equalToConstant: 180)
        ])
    }
    
    private func setupTitleLabelConstraints() {
        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: thumbnailImageView.bottomAnchor, constant: 8),
            titleLabel.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 8),
            titleLabel.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -8)
        ])
    }
    
    private func setupMetadataLabelConstraints() {
        NSLayoutConstraint.activate([
            metadataLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 4),
            metadataLabel.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 8),
            metadataLabel.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -8),
            metadataLabel.bottomAnchor.constraint(equalTo: cardView.bottomAnchor, constant: -8)
        ])
    }
}
