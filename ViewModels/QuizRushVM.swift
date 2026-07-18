import Foundation
import SwiftUI
import Combine

struct TriviaQuestion: Identifiable {
    var id = UUID()
    let question: String
    let correctAnswer: String
    let incorrectAnswers: [String]
    let answers: [String]
    
    init(question: String, correctAnswer: String, incorrectAnswers: [String]) {
        self.question = question
        self.correctAnswer = correctAnswer
        self.incorrectAnswers = incorrectAnswers
        self.answers = (incorrectAnswers + [correctAnswer]).shuffled()
    }
}

class QuizRushVM: ObservableObject {
    @Published var questions: [TriviaQuestion] = []
    @Published var currentQuestionIndex = 0
    @Published var score = 0
    @Published var isLoading = true
    @Published var isGameOver = false
    @Published var selectedAnswer: String? = nil
    @Published var isAnswered = false
    @Published var difficulty: DifficultyMode = .medium
    
    private var cancellables = Set<AnyCancellable>()
    
    func fetchQuestions(difficulty: DifficultyMode = .medium) {
        self.difficulty = difficulty
        isLoading = true
        isGameOver = false
        currentQuestionIndex = 0
        score = 0
        selectedAnswer = nil
        isAnswered = false
        
        guard let url = URL(string: "https://opentdb.com/api.php?amount=10&type=multiple") else {
            self.loadOfflineBackupQuestions()
            return
        }
        
        var request = URLRequest(url: url)
        request.timeoutInterval = 3.0
        
        URLSession.shared.dataTaskPublisher(for: request)
            .map { $0.data }
            .decode(type: OpenTDBResponse.self, decoder: JSONDecoder())
            .receive(on: DispatchQueue.main)
            .sink(receiveCompletion: { [weak self] completion in
                if case .failure = completion {
                    // Safe Offline Fallback execution if network is blocked or dead
                    self?.loadOfflineBackupQuestions()
                }
            }, receiveValue: { [weak self] response in
                let mapped = response.results.map { res in
                    TriviaQuestion(
                        question: res.question.htmlDecoded,
                        correctAnswer: res.correct_answer.htmlDecoded,
                        incorrectAnswers: res.incorrect_answers.map { $0.htmlDecoded }
                    )
                }
                if mapped.isEmpty {
                    self?.loadOfflineBackupQuestions()
                } else {
                    self?.questions = mapped
                    self?.isLoading = false
                }
            })
            .store(in: &cancellables)
    }
    
    func submitAnswer(_ answer: String) {
        guard !isAnswered else { return }
        
        selectedAnswer = answer
        isAnswered = true
        
        if answer == questions[currentQuestionIndex].correctAnswer {
            score += difficulty.quizRushPointsPerQuestion
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) { [weak self] in
            guard let self = self else { return }
            self.selectedAnswer = nil
            self.isAnswered = false
            
            if self.currentQuestionIndex + 1 < self.questions.count {
                self.currentQuestionIndex += 1
            } else {
                self.isGameOver = true
            }
        }
    }
    
    private func loadOfflineBackupQuestions() {
        DispatchQueue.main.async {
            self.questions = [
                TriviaQuestion(question: "Which company created the Swift programming language?", correctAnswer: "Apple", incorrectAnswers: ["Google", "Microsoft", "Meta"]),
                TriviaQuestion(question: "What design pattern splits applications into Model, View, and ViewModel?", correctAnswer: "MVVM", incorrectAnswers: ["MVC", "Singleton", "Delegate"]),
                TriviaQuestion(question: "Which framework is used to design declarative layouts natively in modern iOS?", correctAnswer: "SwiftUI", incorrectAnswers: ["UIKit", "Storyboard", "Flutter"]),
                TriviaQuestion(question: "What property wrapper is used to persist basic data in local storage natively?", correctAnswer: "@AppStorage", incorrectAnswers: ["@State", "@Published", "@Binding"]),
                TriviaQuestion(question: "What is the primary programming language used for modern Android development?", correctAnswer: "Kotlin", incorrectAnswers: ["Java", "Swift", "C#"]),
                TriviaQuestion(question: "What is the highest score possible in a single game of 10-pin bowling?", correctAnswer: "300", incorrectAnswers: ["200", "250", "400"]),
                TriviaQuestion(question: "Which gas do plants absorb from the atmosphere for photosynthesis?", correctAnswer: "Carbon Dioxide", incorrectAnswers: ["Oxygen", "Nitrogen", "Hydrogen"]),
                TriviaQuestion(question: "What is the largest planet in our Solar System?", correctAnswer: "Jupiter", incorrectAnswers: ["Saturn", "Neptune", "Earth"]),
                TriviaQuestion(question: "How many bits are in a single byte?", correctAnswer: "8", incorrectAnswers: ["4", "16", "32"]),
                TriviaQuestion(question: "Which gaming console was released by Sony in 1994?", correctAnswer: "PlayStation", incorrectAnswers: ["Xbox", "Nintendo 64", "Dreamcast"])
            ].shuffled()
            self.isLoading = false
        }
    }
}

// OpenTDB API Decoding Structures
struct OpenTDBResponse: Codable {
    let results: [OpenTDBResult]
}

struct OpenTDBResult: Codable {
    let question: String
    let correct_answer: String
    let incorrect_answers: [String]
}

extension String {
    var htmlDecoded: String {
        var text = self
        text = text.replacingOccurrences(of: "&quot;", with: "\"")
        text = text.replacingOccurrences(of: "&#039;", with: "'")
        text = text.replacingOccurrences(of: "&amp;", with: "&")
        text = text.replacingOccurrences(of: "&lt;", with: "<")
        text = text.replacingOccurrences(of: "&gt;", with: ">")
        text = text.replacingOccurrences(of: "&deg;", with: "°")
        text = text.replacingOccurrences(of: "&nbsp;", with: " ")
        text = text.replacingOccurrences(of: "&eacute;", with: "é")
        text = text.replacingOccurrences(of: "&rsquo;", with: "’")
        text = text.replacingOccurrences(of: "&lsquo;", with: "‘")
        text = text.replacingOccurrences(of: "&ldquo;", with: "“")
        text = text.replacingOccurrences(of: "&rdquo;", with: "”")
        text = text.replacingOccurrences(of: "&hellip;", with: "…")
        
        if text.contains("&#") {
            let regex = try? NSRegularExpression(pattern: "&#(x?[0-9a-fA-F]+);", options: [])
            let nsText = text as NSString
            let matches = regex?.matches(in: text, options: [], range: NSRange(location: 0, length: nsText.length)) ?? []
            for match in matches.reversed() {
                let entityRange = match.range
                let codeRange = match.range(at: 1)
                let codeStr = nsText.substring(with: codeRange)
                var codePoint: UInt32?
                if codeStr.hasPrefix("x") || codeStr.hasPrefix("X") {
                    codePoint = UInt32(codeStr.dropFirst(), radix: 16)
                } else {
                    codePoint = UInt32(codeStr, radix: 10)
                }
                if let cp = codePoint, let scalar = UnicodeScalar(cp) {
                    let charStr = String(scalar)
                    let fullEntity = nsText.substring(with: entityRange)
                    text = text.replacingOccurrences(of: fullEntity, with: charStr)
                }
            }
        }
        return text
    }
}
