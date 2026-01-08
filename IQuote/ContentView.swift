//
//  ContentView.swift
//  IQuote
//
//  Created by Pandolfo Diego on 08.01.26.
//

import FoundationModels
import SwiftUI

@available(macOS 26.0, *)
struct ContentView: View {

    @StateObject private var vm = ContentViewModel()

    @State private var prompt: String = ""
    
    private var backupPrompt: String = "say something motivational "
    private var predifinedPromtAdjustment: String = " say it in a fun way"

    var body: some View {
        VStack {
            Spacer()

            ScrollView {
                switch vm.largeLanguageModel.availability {
                case .available:
                    if vm.response.isEmpty {
                        if vm.isLoading {
                            ProgressView()
                        } else {
                            Text(
                                "Enter a Promt or Press the button to get a motivational quote"
                            )
                            .foregroundStyle(.tertiary)
                            .multilineTextAlignment(.center)
                            .font(.title)
                        }

                    } else {
                        Text(vm.response)
                            .multilineTextAlignment(.leading)
                            .font(Font.title.bold())
                    }
                case .unavailable(.deviceNotEligible):
                    Text("your device is not eligible")
                case .unavailable(.appleIntelligenceNotEnabled):
                    Text(" enable apple intelligence")
                case .unavailable(.modelNotReady):
                    Text("the Ai model is not ready")
                case .unavailable(_):
                    Text("Ai feauture unavailable for an unkown reason.")
                }
            }

            Spacer()
            TextField("Enter your promt: ", text: $prompt)
                .glassEffect(.regular.interactive()).padding()
            Spacer()

            Button {
                //async action using Task{}
                Task {
                    if prompt.isEmpty {
                        await vm.handlePrompt(backupPrompt + predifinedPromtAdjustment)
                    }
                    else {
                        await vm.handlePrompt(prompt + predifinedPromtAdjustment)
                    }
                }

            } label: {
                Text("Submit")
            }.buttonStyle(.borderedProminent).buttonSizing(.flexible)
                .glassEffect(.regular.interactive())

        }
        .padding().tint(.purple)
    }
}

#Preview {

}
