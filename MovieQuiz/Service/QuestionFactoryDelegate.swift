//
//  QuestionFactoryDelegate.swift
//  MovieQuiz
//
//  Created by Константин Кащеев on 23.07.2026.
//

import Foundation
protocol QuestionFactoryDelegate: AnyObject {
    func didReceiveNextQuestion(question: QuizQuestion?)
    func didLoadDataFromServer()
    func didFailToLoadData(with error: Error)
}
