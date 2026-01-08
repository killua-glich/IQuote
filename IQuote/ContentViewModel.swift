//
//  ContentViewModel.swift
//  IQuote
//
//  Created by Pandolfo Diego on 08.01.26.
//

import Foundation
import FoundationModels
import SwiftUI
import Observation
import Combine

@MainActor
class ContentViewModel: ObservableObject {
    @Published var isLoading: Bool = false
    @Published var response: String = ""
    
    var largeLanguageModel = SystemLanguageModel.default
    //manages the prompt and recieving responses
    var session = LanguageModelSession()

    public func handlePrompt(_ prompt: String) async {
        isLoading = true
        defer { isLoading = false }  //sets isLoading to false when tasks ends even with an error

        do {
            let replay = try await self.session.respond(to: prompt)
            response = replay.content
        } catch {
            response = "error: \(error.localizedDescription)"
        }
    }
}
