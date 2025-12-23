//
//  FavoritesViewController.swift
//  UIKit-NewsApp
//
//  Created by mac on 22/12/2025.
//

import UIKit

class FavoritesViewController: UIViewController {
    
    @IBOutlet weak var favoritesCollectionView: UICollectionView!
    
   
    // MARK: - Properties
    var viewModel: FavoritesViewModel!

    private let emptyStateView = EmptyStateView(
        imageName: "star",
        title: "No Favorites Yet",
        message: "Save articles you love to see them here."
    )

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()

        title = "Favorites"
        navigationController?.navigationBar.prefersLargeTitles = true

        setupCollectionView()
        setupEmptyStateView()

        viewModel.delegate = self
        viewModel.fetchFavorites()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        viewModel.fetchFavorites()
    }

    // MARK: - Setup
    private func setupCollectionView() {
        favoritesCollectionView.register(
            ArticleCollectionViewCell.self,
            forCellWithReuseIdentifier: ArticleCollectionViewCell.identifier
        )

        favoritesCollectionView.delegate = self
        favoritesCollectionView.dataSource = self
        favoritesCollectionView.collectionViewLayout = makeLayout()
    }

    private func makeLayout() -> UICollectionViewLayout {
        UICollectionViewCompositionalLayout { _, _ in

            let item = NSCollectionLayoutItem(
                layoutSize: .init(
                    widthDimension: .fractionalWidth(1),
                    heightDimension: .absolute(260)
                )
            )

            let group = NSCollectionLayoutGroup.vertical(
                layoutSize: item.layoutSize,
                subitems: [item]
            )

            let section = NSCollectionLayoutSection(group: group)
            section.interGroupSpacing = 18
            section.contentInsets = .init(
                top: 12,
                leading: 24,
                bottom: 12,
                trailing: 24
            )

            return section
        }
    }

    private func setupEmptyStateView() {
        emptyStateView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(emptyStateView)

        NSLayoutConstraint.activate([
            emptyStateView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            emptyStateView.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            emptyStateView.leadingAnchor.constraint(greaterThanOrEqualTo: view.leadingAnchor, constant: 24),
            emptyStateView.trailingAnchor.constraint(lessThanOrEqualTo: view.trailingAnchor, constant: -24)
        ])
    }

    private func updateUI() {
        let hasFavorites = !viewModel.favorites.isEmpty
        favoritesCollectionView.isHidden = !hasFavorites
        emptyStateView.isHidden = hasFavorites
        favoritesCollectionView.reloadData()
    }
}

// MARK: - ViewModel Delegate
extension FavoritesViewController: FavoritesViewModelDelegate {
    func favoritesDidUpdate() {
        DispatchQueue.main.async { [weak self] in
            self?.updateUI()
        }
    }

}

// MARK: - CollectionView
extension FavoritesViewController: UICollectionViewDataSource, UICollectionViewDelegate {

    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        viewModel.favorites.count
    }

    func collectionView(
        _ collectionView: UICollectionView,
        cellForItemAt indexPath: IndexPath
    ) -> UICollectionViewCell {

        let cell = collectionView.dequeueReusableCell(
            withReuseIdentifier: ArticleCollectionViewCell.identifier,
            for: indexPath
        ) as! ArticleCollectionViewCell

        if let article = viewModel.article(at: indexPath.item) {
            cell.configure(with: article)
        }

        return cell
    }

    
    func collectionView(
        _ collectionView: UICollectionView,
        didSelectItemAt indexPath: IndexPath
    ) {
        guard let article = viewModel.article(at: indexPath.item) else { return }
        
        let detailsVC = ArticleDetailViewController(
            article: article,
            favoritesVM: viewModel,
            presentationStyle: .modal
        )
        
        let nav = UINavigationController(rootViewController: detailsVC)
        nav.modalPresentationStyle = .fullScreen
        present(nav, animated: true)
    }

}
