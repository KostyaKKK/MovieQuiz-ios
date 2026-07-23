//
//  QuestionFactoryProtocol.swift
//  MovieQuiz
//
//  Created by Константин Кащеев on 22.07.2026.
//

import Foundation
protocol QuestionFactoryProtocol {
    func requestNextQuestion(at index: Int)
    func setup(delegate: QuestionFactoryDelegate)
}
