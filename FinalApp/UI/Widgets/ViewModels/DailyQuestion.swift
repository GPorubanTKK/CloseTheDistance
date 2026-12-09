//
//  DailyQuestion.swift
//  FinalApp
//
//  Created by Aidan on 12/9/26.
//

import Combine
import Foundation

class DailyQuestionVM: ObservableObject {
	@Published var question: QuestionSet?
	@Published var response = ""
	@Published var submitted = false

	init() {
		Task {
			question = await Database.shared.loadDailyResponseQuestion().get()
		}
	}

	func submit() {
		if !response.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
			submitted = true
		}
	}
}
