//
//  EmptyStateView.swift
//  UIKit-NewsApp
//
//  Created by mac on 22/12/2025.
//

import UIKit

class EmptyStateView: UIView {
    
    // MARK: - Subviews
    private let imageView = UIImageView()
    private let titleLabel = UILabel()
    private let messageLabel = UILabel()
    
    // MARK: - Initializer
    init(imageName: String, title: String, message: String) {
        super.init(frame: .zero)
        setupView()
        configure(imageName: imageName, title: title, message: message)
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupView()
    }
    
    // MARK: - Setup
    private func setupView() {
        let stackView = UIStackView(arrangedSubviews: [imageView, titleLabel, messageLabel])
        stackView.axis = .vertical
        stackView.spacing = 10
        stackView.alignment = .center
        stackView.translatesAutoresizingMaskIntoConstraints = false
        
        addSubview(stackView)
        
        // Constraints for stackView
        NSLayoutConstraint.activate([
            stackView.centerXAnchor.constraint(equalTo: centerXAnchor),
            stackView.leadingAnchor.constraint(greaterThanOrEqualTo: leadingAnchor, constant: 24),
            stackView.trailingAnchor.constraint(lessThanOrEqualTo: trailingAnchor, constant: -24)
        ])
        
        // ImageView styling
        imageView.contentMode = .scaleToFill
        imageView.tintColor = UIColor(named: "PrimaryColor")
        imageView.setContentHuggingPriority(.defaultHigh, for: .vertical)
        
        NSLayoutConstraint.activate([
            imageView.widthAnchor.constraint(equalToConstant: 60),
            imageView.heightAnchor.constraint(equalToConstant: 60)
        ])

        
        // Title label styling
        titleLabel.font = UIFont.systemFont(ofSize: 20, weight: .semibold)
        titleLabel.textAlignment = .center
        titleLabel.numberOfLines = 0
        
        // Message label styling
        messageLabel.font = UIFont.systemFont(ofSize: 14, weight: .regular)
        messageLabel.textColor = .secondaryLabel
        messageLabel.textAlignment = .center
        messageLabel.numberOfLines = 0
    }
    
    // MARK: - Configure content
    func configure(imageName: String, title: String, message: String) {
        imageView.image = UIImage(systemName: imageName)
        titleLabel.text = title
        messageLabel.text = message
    }
}
