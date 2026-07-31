//
//  StatisticServiceProtocol.swift
//  MovieQuiz
//
//  Created by Константин Кащеев on 24.07.2026.
//

import Foundation
protocol StatisticServiceProtocol {
    var gamesCount: Int { get set }
    var bestGame: GameResult { get set}
    var totalAccuracy: Double { get }
    
    func store(correct count: Int, total amount: Int)
}
