import UIKit

final class MovieQuizViewController: UIViewController, QuestionFactoryDelegate {
    //Outlets
    @IBOutlet private var imageView: UIImageView!
    @IBOutlet private var textLabel: UILabel!
    @IBOutlet private var counterLabel: UILabel!
    @IBOutlet private var yesButton: UIButton!
    @IBOutlet private var noButton: UIButton!
    
    //Mark Proporties
    private var currentQuestionIndex = 0
    private var correctAnswers = 0
    private var gamesCount = 0
    private var bestScore = 0
    private var bestScoreData = ""
    private var totalCorrectAnswers = 0
    
    private let questionsAmount: Int = 10
    private var currentQuestion: QuizQuestion?
    private let questionFactory: QuestionFactoryProtocol = QuestionFactory()
    
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
                questionFactory.setup(delegate: self)
        questionFactory.requestNextQuestion(at: currentQuestionIndex)
            }
    
    // MARK: - QuestionFactoryDelegate
    func didReceiveNextQuestion(question: QuizQuestion?) {
        guard let question = question else {
                return
            }

            currentQuestion = question
            let viewModel = convert(model: question)
            
            DispatchQueue.main.async { [weak self] in
                self?.show(quiz: viewModel)
            }
    }
        @IBAction func noButtonClicked(_ sender: UIButton) {
            guard let currentQuestion = currentQuestion else {return}
            showAnswerResult(isCorrect: !currentQuestion.correctAnswer)
        }
        @IBAction func yesButtonClicked(_ sender: UIButton) {
            guard let currentQuestion else {return}
            showAnswerResult(isCorrect: currentQuestion.correctAnswer)
        }
        private func showAnswerResult(isCorrect: Bool) {
            if isCorrect {
                correctAnswers += 1
            }
            yesButton.isEnabled = false
            noButton.isEnabled = false
            imageView.layer.masksToBounds = true
            imageView.layer.borderWidth = 8
            imageView.layer.borderColor = isCorrect ? UIColor.ypGreen.cgColor: UIColor.ypRed.cgColor
            imageView.layer.cornerRadius = 20
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                [weak self ] in guard let self = self else {return}
                self.showNextQuestionResults()
            }
        }
    private func showNextQuestionResults() {
        if currentQuestionIndex == questionsAmount - 1 {
            gamesCount += 1
            totalCorrectAnswers += correctAnswers
            if correctAnswers >= bestScore {
                bestScore = correctAnswers
                let dateFormatter = DateFormatter()
                dateFormatter.dateFormat = "dd.MM.yyyy HH:mm"
                bestScoreData = dateFormatter.string(from: Date())
            }
            let totalQuestionAsked = gamesCount * questionsAmount
            let averageScore = Double(totalCorrectAnswers) / Double(totalQuestionAsked) * 100
            let text = """
            Ваш результат: \(correctAnswers)/\(questionsAmount)
            Количество сыгранных квизов: \(gamesCount)
            Рекорд: \(bestScore)/\(questionsAmount) (\(bestScoreData))
            Средняя точность:   \(String(format: "%.2f", averageScore))%
            """
            let viewModel = QuizResultsViewModel(
                title: "Этот раунд окончен!",
                text: text,
                buttonText: "Сыграть ещё раз")
            show(quiz: viewModel)
        } else {
            currentQuestionIndex += 1
            questionFactory.requestNextQuestion(at: currentQuestionIndex)
                imageView.layer.borderWidth = 0
            }
        }

        private func convert(model: QuizQuestion) -> QuizStepViewModel {
            QuizStepViewModel (
                image: UIImage(named: model.imageName) ?? UIImage(),
                question: model.text,
                questionNumber: "\(currentQuestionIndex + 1)/\(questionsAmount)")
        }
        private func show(quiz step: QuizStepViewModel) {
            imageView.layer.borderWidth = 0
            imageView.image = step.image
            textLabel.text = step.question
            counterLabel.text = step.questionNumber
            yesButton.isEnabled = true
            noButton.isEnabled = true
        }
        private func show(quiz result: QuizResultsViewModel) {
            let alert = UIAlertController(
                title: result.title,
                message: result.text,
                preferredStyle: .alert)
            let action = UIAlertAction(title: result.buttonText, style: .default) { [weak self]_ in guard let self = self else { return }
                self.currentQuestionIndex = 0
                self.correctAnswers = 0
                self.questionFactory.requestNextQuestion(at: self.currentQuestionIndex)
                        }
            alert.addAction(action)
            present(alert, animated: true, completion: nil)
        }
        private func showNetworkError(message: String) {
            imageView.layer.borderWidth = 0
            let viewModel = QuizResultsViewModel(title: "Что-то пошло не так(", text: message, buttonText: "Попробовать еще раз")
            show(quiz: viewModel)
        }
}


/*
 Mock-данные
 
 
 Картинка: The Godfather
 Настоящий рейтинг: 9,2
 Вопрос: Рейтинг этого фильма больше чем 6?
 Ответ: ДА
 
 
 Картинка: The Dark Knight
 Настоящий рейтинг: 9
 Вопрос: Рейтинг этого фильма больше чем 6?
 Ответ: ДА
 
 
 Картинка: Kill Bill
 Настоящий рейтинг: 8,1
 Вопрос: Рейтинг этого фильма больше чем 6?
 Ответ: ДА
 
 
 Картинка: The Avengers
 Настоящий рейтинг: 8
 Вопрос: Рейтинг этого фильма больше чем 6?
 Ответ: ДА
 
 
 Картинка: Deadpool
 Настоящий рейтинг: 8
 Вопрос: Рейтинг этого фильма больше чем 6?
 Ответ: ДА
 
 
 Картинка: The Green Knight
 Настоящий рейтинг: 6,6
 Вопрос: Рейтинг этого фильма больше чем 6?
 Ответ: ДА
 
 
 Картинка: Old
 Настоящий рейтинг: 5,8
 Вопрос: Рейтинг этого фильма больше чем 6?
 Ответ: НЕТ
 
 
 Картинка: The Ice Age Adventures of Buck Wild
 Настоящий рейтинг: 4,3
 Вопрос: Рейтинг этого фильма больше чем 6?
 Ответ: НЕТ
 
 
 Картинка: Tesla
 Настоящий рейтинг: 5,1
 Вопрос: Рейтинг этого фильма больше чем 6?
 Ответ: НЕТ
 
 
 Картинка: Vivarium
 Настоящий рейтинг: 5,8
 Вопрос: Рейтинг этого фильма больше чем 6?
 Ответ: НЕТ
*/
