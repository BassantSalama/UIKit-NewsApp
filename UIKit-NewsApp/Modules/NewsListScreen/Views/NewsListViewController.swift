//
//  NewsListViewController.swift
//  UIKit-NewsApp
//
//  Created by mac on 22/12/2025.
//

import UIKit

class NewsListViewController: UIViewController {
    
    // MARK: - Outlets
    @IBOutlet weak var newsCollectionView: UICollectionView!
    
    // MARK: - Properties
    private let viewModel = NewsViewModel()
    var favoritesViewModel: FavoritesViewModel?
    private let networkMonitor = NetworkMonitor()
    private let offlineBannerView = OfflineBannerView()
    
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        loadData()
        setupCollectionView()
        setupOfflineBanner()
        bindViewModel()
        observeNetwork()
        updateUI(isConnected: networkMonitor.isConnected)

           if networkMonitor.isConnected {
               loadData()
           }
    }
    
    private func updateUI(isConnected: Bool) {
        newsCollectionView.isHidden = !isConnected
        offlineBannerView.isHidden = isConnected
    }

    
    private func loadData() {
        viewModel.fetchTopHeadlines()
    }
    
    // MARK: - CollectionView Setup
    private func setupCollectionView() {
        
        newsCollectionView.register(
            ArticleCollectionViewCell.self,
            forCellWithReuseIdentifier: ArticleCollectionViewCell.identifier
        )
        
        newsCollectionView.layer.cornerRadius = 16
        newsCollectionView.clipsToBounds = true
        
        newsCollectionView.delegate = self
        newsCollectionView.dataSource = self
        
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .vertical
        layout.minimumLineSpacing = 18
        layout.sectionInset = UIEdgeInsets(top: 12, left: 24, bottom: 12, right: 24)
        
        newsCollectionView.setCollectionViewLayout(layout, animated: false)
    }
    
    
    // MARK: - Offline Banner
    private func setupOfflineBanner() {
        
        offlineBannerView.translatesAutoresizingMaskIntoConstraints = false
        offlineBannerView.isHidden = true
        view.addSubview(offlineBannerView)
        
        NSLayoutConstraint.activate([
            offlineBannerView.topAnchor.constraint(equalTo: newsCollectionView.topAnchor),
            offlineBannerView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            offlineBannerView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            offlineBannerView.bottomAnchor.constraint(equalTo: newsCollectionView.bottomAnchor)
        ])
    }
    
    // MARK: - Bind ViewModel
    private func bindViewModel() {
        
        viewModel.onArticlesUpdated = { [weak self] in
            self?.newsCollectionView.reloadData()
        }
        
        viewModel.onLoadingStateChanged = { isLoading in
            print("Loading: \(isLoading)")
        }
        
        viewModel.onError = { error in
            print("Error: \(error)")
        }
    }
    
    // MARK: - Network Monitor
    private func observeNetwork() {

        // تابع الشبكة
        networkMonitor.onStatusChanged = { [weak self] isConnected in
            DispatchQueue.main.async {
                guard let self = self else { return }

                // UI
                self.newsCollectionView.isHidden = !isConnected
                self.offlineBannerView.isHidden = isConnected

                // Data fetch لما النت ييجي
                if isConnected {
                    self.viewModel.fetchTopHeadlines()
                }
            }
        }
        
        // تحديث أولي بناءً على حالة الشبكة الحالية
        let isConnected = networkMonitor.isConnected
        self.newsCollectionView.isHidden = !isConnected
        self.offlineBannerView.isHidden = isConnected
        
        if isConnected {
            self.viewModel.fetchTopHeadlines()
        }
    }

}

// MARK: - UICollectionView DataSource
extension NewsListViewController: UICollectionViewDataSource {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        viewModel.articles.count
    }
    
    func collectionView(
        _ collectionView: UICollectionView,
        cellForItemAt indexPath: IndexPath
    ) -> UICollectionViewCell {
        
        let cell = collectionView.dequeueReusableCell(
            withReuseIdentifier: ArticleCollectionViewCell.identifier,
            for: indexPath
        ) as! ArticleCollectionViewCell
        
        cell.configure(with: viewModel.articles[indexPath.item])
        return cell
    }
}

// MARK: - UICollectionViewDelegateFlowLayout
extension NewsListViewController: UICollectionViewDelegateFlowLayout {
    
    func collectionView(
        _ collectionView: UICollectionView,
        layout collectionViewLayout: UICollectionViewLayout,
        sizeForItemAt indexPath: IndexPath
    ) -> CGSize {
        
        let width = collectionView.bounds.width - 48
        return CGSize(width: width, height: 260)
    }
}

extension NewsListViewController: UICollectionViewDelegate {
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        
        let selectedArticle = viewModel.articles[indexPath.item]
        
        guard let favoritesVM = favoritesViewModel else { return }
        
        let detailVC = ArticleDetailViewController(
            article: selectedArticle,
            favoritesVM:favoritesVM,
            presentationStyle: .push
        )
        
        navigationController?.pushViewController(detailVC, animated: true)
    }
    
}
