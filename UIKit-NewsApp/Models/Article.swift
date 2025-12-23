//
//  Article.swift
//  UIKit-NewsApp
//
//  Created by mac on 22/12/2025.
//

struct NewsResponse: Decodable {
    let articles: [Article]
}

struct Article: Identifiable, Decodable {
    let title: String
    let url: String
    let urlToImage: String?
    let publishedAt: String
    let content: String?

    var id: String { url }
}
