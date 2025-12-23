//
//  NewsViewModel'.swift
//  UIKit-NewsApp
//
//  Created by mac on 22/12/2025.
//

import Foundation

final class NewsViewModel {

    private(set) var articles: [Article] = []

    var isLoading: Bool = false {
        didSet { onLoadingStateChanged?(isLoading) }
    }

    var onArticlesUpdated: (() -> Void)?
    var onError: ((String) -> Void)?
    var onLoadingStateChanged: ((Bool) -> Void)?

    func fetchTopHeadlines() {

        isLoading = true

        guard let url = URL(string: NewsAPI.Endpoint.topHeadlinesUS) else {
            isLoading = false
            onError?("Invalid URL")
            return
        }

        let request = APIRequestBuilder(url: url)
            .setMethod(.GET)
            .build()

        NetworkManager.shared.request(request) { [weak self] (result: Result<NewsResponse, APIError>) in
            DispatchQueue.main.async {
                self?.isLoading = false

                switch result {
                case .success(let response):
                    self?.articles = response.articles
                    self?.onArticlesUpdated?()

                case .failure(let error):
                    self?.onError?(error.localizedDescription)
                }
            }
        }
    }
}
