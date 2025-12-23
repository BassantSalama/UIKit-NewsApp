//
//  NewsHeaderView.swift
//  UIKit-NewsApp
//
//  Created by mac on 22/12/2025.
//

import UIKit

final class NewsHeaderView: UIView {

    private let profileImage = UIImageView()
    private let titleLabel = UILabel()
    private let subtitleLabel = UILabel()
    private let searchIcon = UIImageView()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setup()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setup()
    }

    private func setup() {
        profileImage.image = UIImage(systemName: "person.circle.fill")
        profileImage.tintColor = UIColor(named: "PrimaryColor")
        profileImage.translatesAutoresizingMaskIntoConstraints = false
        profileImage.widthAnchor.constraint(equalToConstant: 50).isActive = true
        profileImage.heightAnchor.constraint(equalToConstant: 50).isActive = true

        titleLabel.text = "Basant"
        titleLabel.font = .boldSystemFont(ofSize: 18)

        subtitleLabel.text = "Explore World News"
        subtitleLabel.font = .systemFont(ofSize: 14)
        subtitleLabel.textColor = .secondaryLabel

        let textStack = UIStackView(arrangedSubviews: [titleLabel, subtitleLabel])
        textStack.axis = .vertical
        textStack.spacing = 2

        searchIcon.image = UIImage(systemName: "magnifyingglass")
        searchIcon.tintColor = UIColor(named: "PrimaryColor")

        let mainStack = UIStackView(arrangedSubviews: [
            profileImage,
            textStack,
            UIView(),
            searchIcon
        ])
        mainStack.axis = .horizontal
        mainStack.alignment = .center
        mainStack.spacing = 12

        addSubview(mainStack)
        mainStack.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            mainStack.topAnchor.constraint(equalTo: topAnchor, constant: 12),
            mainStack.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -12),
            mainStack.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            mainStack.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16)
        ])
    }
}
