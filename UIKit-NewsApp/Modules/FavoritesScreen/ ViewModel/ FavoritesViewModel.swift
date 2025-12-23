//
//   FavoritesViewModel.swift
//  UIKit-NewsApp
//
//  Created by mac on 22/12/2025.
//

import Foundation
import CoreData

protocol FavoritesViewModelDelegate: AnyObject {
    func favoritesDidUpdate()
}

final class FavoritesViewModel {
    
    // MARK: - Properties
    private let context: NSManagedObjectContext
    
    private(set) var favorites: [FavoriteArticle] = [] {
        didSet {
            delegate?.favoritesDidUpdate()
        }
    }
    
    weak var delegate: FavoritesViewModelDelegate?
    
    // MARK: - Init
    init(context: NSManagedObjectContext = PersistenceController.shared.container.viewContext) {
        self.context = context
        fetchFavorites()
    }
    
    // MARK: - Fetch
    func fetchFavorites() {
        let request: NSFetchRequest<FavoriteArticle> = FavoriteArticle.fetchRequest()
        do {
            favorites = try context.fetch(request)
        } catch {
            print("Fetch error:", error)
            favorites = []
        }
    }
    
    func isFavorite(article: Article) -> Bool {
        favorites.contains { $0.url == article.url }
    }
    
    func toggleFavorite(article: Article) {
        if isFavorite(article: article) {
            removeFavorite(article: article)
        } else {
            addFavorite(article: article)
        }
    }
    
    // MARK: - Helpers
    func article(at index: Int) -> Article? {
        guard favorites.indices.contains(index) else {
            return nil
        }
        
        let fav = favorites[index]
        return Article(
            title: fav.title ?? "No Title",
            url: fav.url ?? "",
            urlToImage: fav.urlToImage,
            publishedAt: fav.publishedAt ?? "",
            content: fav.content
        )
    }
    
    // MARK: - Private
    private func addFavorite(article: Article) {
        guard !isFavorite(article: article) else { return }
        guard !article.url.isEmpty else { return }

        let fav = FavoriteArticle(context: context)
        fav.url = article.url
        fav.title = article.title
        fav.urlToImage = article.urlToImage
        fav.publishedAt = article.publishedAt
        fav.content = article.content
        save()
    }

    
    private func removeFavorite(article: Article) {
        guard let fav = favorites.first(where: { $0.url == article.url }) else { return }
        context.delete(fav)
        save()
    }
    
    private func save() {
        do {
            try context.save()
            fetchFavorites()
        } catch {
            print("Save error:", error)
            context.rollback()
        }
    }
}
