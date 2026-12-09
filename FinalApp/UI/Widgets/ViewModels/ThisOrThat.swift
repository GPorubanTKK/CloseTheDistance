import Foundation
public import Combine

class ThisOrThatVM: ObservableObject {    
    @Published var answer = QuestionSet(question: "", answers: [])
    @Published var choice = -1
    
    init() {
        answer = tOrTs.randomElement()!
    }
    
    func pickLeft() {
        if(choice < 0) {
            choice = 0
            Task {
                await Database.shared.answerDailyQuestion(answerIndex: 0)
            }
        }
    }
    
    func pickRight() {
        if(choice < 0) {
            choice = 1
            Task {
                await Database.shared.answerDailyQuestion(answerIndex: 1)
            }
        }
    }
}

private let tOrTs: [QuestionSet] = [
    QuestionSet(question: "Cats or Dogs", answers: ["Cats", "Dogs"]),
    QuestionSet(question: "Tacos or Pizza", answers: ["Tacos", "Pizza"]),
    QuestionSet(question: "Mountains or Beach", answers: ["Mountains", "Beach"])
]
