//
//  ArticleCardView.swift
//  UIKit-NewsApp
//
//  Created by mac on 22/12/2025.
//

import UIKit

final class ArticleCardView: UIView {

    let imageView = UIImageView()
    let titleLabel = UILabel()
    let dateLabel = UILabel()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupUI()
    }

    private func setupUI() {
        backgroundColor = .white
        layer.cornerRadius = 16
        layer.shadowColor = UIColor.black.cgColor
        layer.shadowOpacity = 0.06
        layer.shadowRadius = 6
        layer.shadowOffset = CGSize(width: 0, height: 4)

        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true

        imageView.layer.cornerRadius = 16
        imageView.clipsToBounds = true

        titleLabel.font = .systemFont(ofSize: 17, weight: .semibold)
        titleLabel.numberOfLines = 3

        dateLabel.font = .systemFont(ofSize: 12)
        dateLabel.textColor = .secondaryLabel

        
        let stack = UIStackView(arrangedSubviews: [titleLabel, dateLabel])
        stack.axis = .vertical
        stack.spacing = 6

        dateLabel.setContentCompressionResistancePriority(.required, for: .vertical)
        titleLabel.setContentCompressionResistancePriority(.defaultLow, for: .vertical)

        addSubview(imageView)
        addSubview(stack)

        imageView.translatesAutoresizingMaskIntoConstraints = false
        stack.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            imageView.topAnchor.constraint(equalTo: topAnchor),
            imageView.leadingAnchor.constraint(equalTo: leadingAnchor),
            imageView.trailingAnchor.constraint(equalTo: trailingAnchor),
            imageView.heightAnchor.constraint(equalToConstant: 170),

            stack.topAnchor.constraint(equalTo: imageView.bottomAnchor, constant: 12),
            stack.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 14),
            stack.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -14),
            stack.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -14)
            
            
        ])
    }

    func configure(with article: Article) {
        titleLabel.text = article.title
        dateLabel.text = article.publishedAt
        imageView.image = nil

        if let urlString = article.urlToImage,
           let url = URL(string: urlString) {

            NetworkManager.shared.loadImage(from: url) { [weak self] result in
                DispatchQueue.main.async {
                    if case .success(let data) = result {
                        self?.imageView.image = UIImage(data: data)
                    }
                }
            }
        }
    }

    func prepareForReuse() {
        imageView.image = nil
        titleLabel.text = nil
        dateLabel.text = nil
    }

}

