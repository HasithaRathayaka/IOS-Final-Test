import Foundation
import SwiftUI
import Combine

struct TriviaQuestion: Codable, Identifiable {
    var id = UUID()
    let question: String
    let correctAnswer: String
    let incorrectAnswers: [String]
    let allAnswers: [String]
    
    enum CodingKeys: String, CodingKey {
        case question, correctAnswer, incorrectAnswers, allAnswers
    }
    
    init(question: String, correctAnswer: String, incorrectAnswers: [String], allAnswers: [String]? = nil) {
        self.id = UUID()
        self.question = question
        self.correctAnswer = correctAnswer
        self.incorrectAnswers = incorrectAnswers
        self.allAnswers = allAnswers ?? (incorrectAnswers + [correctAnswer]).shuffled()
    }
    
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = UUID()
        self.question = try container.decode(String.self, forKey: .question)
        self.correctAnswer = try container.decode(String.self, forKey: .correctAnswer)
        self.incorrectAnswers = try container.decode([String].self, forKey: .incorrectAnswers)
        if let decodedAnswers = try? container.decode([String].self, forKey: .allAnswers) {
            self.allAnswers = decodedAnswers
        } else {
            self.allAnswers = (self.incorrectAnswers + [self.correctAnswer]).shuffled()
        }
    }
}

class QuizRushVM: ObservableObject {
    @Published var questions: [TriviaQuestion] = []
    @Published var currentQuestionIndex = 0
    @Published var score = 0
    @Published var isLoading = true
    @Published var isGameOver = false
    @Published var selectedAnswer: String? = nil
    @Published var isAnsweringBlocked = false
    @Published var questionTimeRemaining: Double = 10.0
    @Published var questionTotalTime: Double = 10.0
    @Published var currentDifficulty: DifficultyMode = .medium
    
    private var cancellables = Set<AnyCancellable>()
    private var questionTimerCancellable: AnyCancellable?
    
    func fetchQuestions(difficulty: DifficultyMode = .medium) {
        currentDifficulty = difficulty
        isLoading = true
        isGameOver = false
        currentQuestionIndex = 0
        score = 0
        selectedAnswer = nil
        isAnsweringBlocked = false
        
        let difficultyParam: String
        switch difficulty {
        case .easy: difficultyParam = "easy"
        case .medium: difficultyParam = "medium"
        case .hard: difficultyParam = "hard"
        }
        
        let urlString = "https://opentdb.com/api.php?amount=10&type=multiple&difficulty=\(difficultyParam)"
        let fallbackUrlString = "https://opentdb.com/api.php?amount=10&type=multiple"
        
        guard let url = URL(string: urlString) ?? URL(string: fallbackUrlString) else {
            self.loadOfflineBackupQuestions()
            return
        }
        
        URLSession.shared.dataTaskPublisher(for: url)
            .timeout(3.5, scheduler: DispatchQueue.global(qos: .userInitiated))
            .map { $0.data }
            .decode(type: OpenTDBResponse.self, decoder: JSONDecoder())
            .map { response in
                response.results.map { res in
                    TriviaQuestion(
                        question: res.question.htmlDecoded,
                        correctAnswer: res.correct_answer.htmlDecoded,
                        incorrectAnswers: res.incorrect_answers.map { $0.htmlDecoded }
                    )
                }
            }
            .receive(on: DispatchQueue.main)
            .sink(receiveCompletion: { [weak self] completion in
                if case .failure = completion {
                    // Safe Offline Fallback execution if network is blocked or dead
                    self?.loadOfflineBackupQuestions()
                }
            }, receiveValue: { [weak self] mapped in
                if mapped.isEmpty {
                    self?.loadOfflineBackupQuestions()
                } else {
                    self?.questions = mapped
                    self?.isLoading = false
                    self?.startQuestionTimer()
                }
            })
            .store(in: &cancellables)
    }
    
    func startQuestionTimer() {
        questionTimerCancellable?.cancel()
        switch currentDifficulty {
        case .easy: questionTotalTime = 15.0
        case .medium: questionTotalTime = 10.0
        case .hard: questionTotalTime = 5.0
        }
        questionTimeRemaining = questionTotalTime
        
        questionTimerCancellable = Timer.publish(every: 0.1, on: .main, in: .common)
            .autoconnect()
            .sink { [weak self] _ in
                guard let self = self, !self.isAnsweringBlocked, !self.isGameOver, !self.isLoading else { return }
                if self.questionTimeRemaining > 0.1 {
                    self.questionTimeRemaining -= 0.1
                } else {
                    self.questionTimeRemaining = 0
                    self.submitAnswer("__timeout__")
                }
            }
    }
    
    func submitAnswer(_ answer: String) {
        guard !isAnsweringBlocked, currentQuestionIndex < questions.count else { return }
        
        questionTimerCancellable?.cancel()
        isAnsweringBlocked = true
        selectedAnswer = answer
        
        let currentQuestion = questions[currentQuestionIndex]
        if answer == currentQuestion.correctAnswer {
            score += 10
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.2) { [weak self] in
            guard let self = self else { return }
            self.selectedAnswer = nil
            self.isAnsweringBlocked = false
            
            if self.currentQuestionIndex + 1 < self.questions.count {
                self.currentQuestionIndex += 1
                self.startQuestionTimer()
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
                TriviaQuestion(question: "Which tool is used for dependency management and project building in iOS?", correctAnswer: "Swift Package Manager", incorrectAnswers: ["CocoaPods", "Carthage", "Gradle"]),
                TriviaQuestion(question: "What does API stand for in software engineering?", correctAnswer: "Application Programming Interface", incorrectAnswers: ["Automated Program Integration", "Applied Protocol Identifier", "Array Process Instruction"]),
                TriviaQuestion(question: "Which version control system is most widely used in software development?", correctAnswer: "Git", incorrectAnswers: ["SVN", "Mercurial", "Perforce"]),
                TriviaQuestion(question: "What database language is standard for relational database management?", correctAnswer: "SQL", incorrectAnswers: ["HTML", "NoSQL", "JSON"]),
                TriviaQuestion(question: "What is the official IDE for Apple app development?", correctAnswer: "Xcode", incorrectAnswers: ["Android Studio", "VS Code", "Eclipse"])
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
        guard self.contains("&") else { return self }
        
        var result = self
        let htmlEntities: [(String, String)] = [
            ("&quot;", "\""),
            ("&#039;", "'"),
            ("&apos;", "'"),
            ("&amp;", "&"),
            ("&lt;", "<"),
            ("&gt;", ">"),
            ("&nbsp;", " "),
            ("&eacute;", "é"),
            ("&Eacute;", "É"),
            ("&ntilde;", "ñ"),
            ("&deg;", "°"),
            ("&hellip;", "…"),
            ("&mdash;", "—"),
            ("&ndash;", "–"),
            ("&rdquo;", "”"),
            ("&ldquo;", "“"),
            ("&rsquo;", "’"),
            ("&lsquo;", "‘"),
            ("&Aacute;", "Á"),
            ("&aacute;", "á"),
            ("&Iacute;", "Í"),
            ("&iacute;", "í"),
            ("&Oacute;", "Ó"),
            ("&oacute;", "ó"),
            ("&Uacute;", "Ú"),
            ("&uacute;", "ú"),
            ("&uuml;", "ü"),
            ("&Uuml;", "Ü")
        ]
        
        for (entity, value) in htmlEntities {
            if result.contains(entity) {
                result = result.replacingOccurrences(of: entity, with: value)
            }
        }
        
        if result.contains("&#") {
            let regex = try? NSRegularExpression(pattern: "&#(x?[0-9a-fA-F]+);", options: [])
            if let regex = regex {
                let matches = regex.matches(in: result, options: [], range: NSRange(location: 0, length: result.utf16.count))
                for match in matches.reversed() {
                    guard let range = Range(match.range, in: result),
                          let numRange = Range(match.range(at: 1), in: result) else { continue }
                    let codeStr = String(result[numRange])
                    let codePoint: UInt32?
                    if codeStr.lowercased().hasPrefix("x") {
                        codePoint = UInt32(codeStr.dropFirst(), radix: 16)
                    } else {
                        codePoint = UInt32(codeStr, radix: 10)
                    }
                    if let cp = codePoint, let scalar = UnicodeScalar(cp) {
                        result.replaceSubrange(range, with: String(Character(scalar)))
                    }
                }
            }
        }
        
        return result
    }
}

