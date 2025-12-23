//
//  ArticleDetailViewController.swift
//  UIKit-NewsApp
//
//  Created by mac on 22/12/2025.
//

import UIKit

enum ArticleDetailPresentationStyle {
    case push
    case modal
}

class ArticleDetailViewController: UIViewController {
    
    var article: Article
    var favoritesVM: FavoritesViewModel
    private let presentationStyle: ArticleDetailPresentationStyle
    
    // MARK: - Init
    init(
        article: Article,
        favoritesVM: FavoritesViewModel,
        presentationStyle: ArticleDetailPresentationStyle
    ) {
        self.article = article
        self.favoritesVM = favoritesVM
        self.presentationStyle = presentationStyle
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    
    // MARK: - UI Components
    private let scrollView = UIScrollView()
    private let contentView = UIView()
    
    private let articleImageView: UIImageView = {
        let iv = UIImageView()
        iv.contentMode = .scaleAspectFill
        iv.clipsToBounds = true
        iv.layer.cornerRadius = 20
        return iv
    }()
    
    private let favoriteButton: UIButton = {
        let btn = UIButton(type: .system)
        btn.tintColor = .white
        btn.backgroundColor = UIColor.systemGray4.withAlphaComponent(0.6)
        btn.layer.cornerRadius = 25
        btn.clipsToBounds = true
        return btn
    }()
    
    private let cardView: UIView = {
        let v = UIView()
        v.backgroundColor = .white
        v.layer.cornerRadius = 24
        v.layer.shadowColor = UIColor.black.cgColor
        v.layer.shadowOpacity = 0.12
        v.layer.shadowRadius = 14
        v.layer.shadowOffset = CGSize(width: 0, height: 6)
        return v
    }()
    
    private let titleLabel = UILabel()
    private let dateLabel = UILabel()
    private let contentLabel = UILabel()
    
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = UIColor.systemGroupedBackground
        setupNavigationBar()
        setupScrollView()
        setupCardView()
        setupLabels()
        configure()
        
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        updateFavoriteButton()
    }
    
    // MARK: - Navigation Bar
    private func setupNavigationBar() {
        navigationItem.title = "Details"
        navigationController?.navigationBar.tintColor = UIColor(named: "PrimaryColor")
        switch presentationStyle {
        case .push:
            
            navigationItem.leftBarButtonItem = nil
            
        case .modal:
            navigationItem.leftBarButtonItem = UIBarButtonItem(
                barButtonSystemItem: .close,
                target: self,
                action: #selector(closeTapped)
            )
        }
    }
    @objc private func closeTapped() {
        dismiss(animated: true)
    }
    
    
    // MARK: - ScrollView & ContentView
    private func setupScrollView() {
        view.addSubview(scrollView)
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        
        scrollView.addSubview(contentView)
        contentView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            contentView.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor),
            
            contentView.widthAnchor.constraint(equalTo: scrollView.frameLayoutGuide.widthAnchor)
        ])
    }
    
    
    // MARK: - Card View & Image
    private func setupCardView() {
        contentView.addSubview(articleImageView)
        contentView.addSubview(favoriteButton)
        contentView.addSubview(cardView)
        
        articleImageView.translatesAutoresizingMaskIntoConstraints = false
        favoriteButton.translatesAutoresizingMaskIntoConstraints = false
        cardView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            articleImageView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 20),
            articleImageView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            articleImageView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            articleImageView.heightAnchor.constraint(equalToConstant: 350),
            
            favoriteButton.topAnchor.constraint(equalTo: articleImageView.topAnchor, constant: 20),
            favoriteButton.trailingAnchor.constraint(equalTo: articleImageView.trailingAnchor, constant: -20),
            favoriteButton.widthAnchor.constraint(equalToConstant: 50),
            favoriteButton.heightAnchor.constraint(equalToConstant: 50),
            
            cardView.topAnchor.constraint(equalTo: articleImageView.bottomAnchor, constant: -60),
            cardView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            cardView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            cardView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -20) // 👈 ده الصح
        ])
        
        favoriteButton.addTarget(self, action: #selector(favoriteTapped), for: .touchUpInside)
    }
    
    // MARK: - Labels
    private func setupLabels() {
        [titleLabel, dateLabel, contentLabel].forEach { cardView.addSubview($0); $0.translatesAutoresizingMaskIntoConstraints = false }
        
        titleLabel.font = .boldSystemFont(ofSize: 22)
        titleLabel.numberOfLines = 0
        
        dateLabel.font = .systemFont(ofSize: 14)
        dateLabel.textColor = .gray
        
        contentLabel.font = .systemFont(ofSize: 16)
        contentLabel.numberOfLines = 0
        contentLabel.textColor = .darkGray
        
        
        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: cardView.topAnchor, constant: 20),
            titleLabel.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 20),
            titleLabel.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -20),
            
            dateLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 4),
            dateLabel.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 20),
            dateLabel.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -20),
            
            contentLabel.topAnchor.constraint(equalTo: dateLabel.bottomAnchor, constant: 16),
            contentLabel.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 20),
            contentLabel.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -20),
            contentLabel.bottomAnchor.constraint(equalTo: cardView.bottomAnchor, constant: -20)
        ])
    }
    
    // MARK: - Configure Content
    private func configure() {
        titleLabel.text = article.title
        dateLabel.text = article.publishedAt
        contentLabel.text = article.content ?? "No content available"
        
        if let urlString = article.urlToImage,
           let url = URL(string: urlString) {

            NetworkManager.shared.loadImage(from: url) { [weak self] result in
                DispatchQueue.main.async {
                    if case .success(let data) = result {
                        self?.articleImageView.image = UIImage(data: data)
                    }
                }
            }
        }
        
        updateFavoriteButton()
    }
    
    private func updateFavoriteButton() {
        let imageName = favoritesVM.isFavorite(article: article) ? "star.fill" : "star"
        favoriteButton.setImage(UIImage(systemName: imageName), for: .normal)
    }
    
    @objc private func favoriteTapped() {
        favoritesVM.toggleFavorite(article: article)
        updateFavoriteButton()
    }
    
}
extension ArticleDetailViewController: FavoritesViewModelDelegate {
    func favoritesDidUpdate() {
        updateFavoriteButton()
    }
}
