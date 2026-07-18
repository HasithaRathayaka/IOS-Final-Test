import Foundation

struct QuizAPIResponse: Codable {
    let results: [QuestionAPIModel]
}

struct QuestionAPIModel: Codable {
    let category: String
    let type: String
    let difficulty: String
    let question: String
    let correctAnswer: String
    let incorrectAnswers: [String]
    
    enum CodingKeys: String, CodingKey {
        case category, type, difficulty, question
        case correctAnswer = "correct_answer"
        case incorrectAnswers = "incorrect_answers"
    }
}

struct QuizQuestion: Identifiable {
    let id = UUID()
    let questionText: String
    let correctAnswer: String
    let shuffledAnswers: [String]
}