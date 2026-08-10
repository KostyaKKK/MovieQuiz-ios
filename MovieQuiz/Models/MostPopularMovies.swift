//
//  MostPopularMovies.swift
//  MovieQuiz
//
//  Created by Константин Кащеев on 09.08.2026.
//

import UIKit
struct MostPopularMovies: Codable {
    let errorMessage: String
    let items: [MostPopularMovie]
}

struct MostPopularMovie: Codable {
    let title: String
    let rating: String
    let imageURL: URL
    
    var resizedImageURL: URL {
            // Создаем строку из адреса
            let urlString = imageURL.absoluteString
            
            // Обрезаем модификаторы качества и добавляем правильный модификатор ._V1_UX600_.jpg
            let imageUrlString = urlString.components(separatedBy: "._")[0] + "._V1_UX600_.jpg"
            
            // Пытаемся создать новый адрес, если не получается — возвращаем исходный
            guard let newURL = URL(string: imageUrlString) else {
                return imageURL
            }
            
            return newURL
        }
    
    private enum CodingKeys: String, CodingKey {
        case title = "fullTitle"
        case rating = "imDbRating"
        case imageURL = "image"
    }
}

