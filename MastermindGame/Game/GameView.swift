//
//  GameView.swift
//  MastermindGame
//
//  Created by Luong, D.H. (Dinh Hieu) on 13/08/2025.
//

import UIKit
import SwiftUI

struct GameView: View {
    
    // MARK: - Properties
    
    private let gameOverHandler: () -> Void
    private let gameSuccessHandler: () -> Void
    @ObservedObject private var viewModel: GameViewModel    
    
    // MARK: - Init
    
    init(gameOverHandler: @escaping () -> Void, gameSuccessHandler: @escaping () -> Void, viewModel: GameViewModel) {
        self.gameOverHandler = gameOverHandler
        self.gameSuccessHandler = gameSuccessHandler
        self.viewModel = viewModel
    }
    
    // MARK: - View
    
    var body: some View {
        VStack(spacing: 20) {
            
            // Timer display
            Text("Time Remaining: \(viewModel.remainingTime) seconds")
                .font(.title2)
                .padding()
            
            // Input boxes
            HStack(spacing: 10) {
                ForEach(0..<GameViewModel.Constants.numberOfCharacters, id: \.self) { index in
                    TextField("", text: $viewModel.guessInput[index])
                        .frame(width: 50, height: 50)
                        .background(viewModel.boxColors[index].opacity(0.3))
                        .border(viewModel.boxColors[index], width: 2)
                        .textFieldStyle(.plain)
                        .multilineTextAlignment(.center)
                        .keyboardType(.alphabet)
                        .textCase(.uppercase)
                        .onChange(of: viewModel.guessInput[index]) { _, newValue in
                            viewModel.guessInput[index] = String(newValue.prefix(1).uppercased())
                        }
                }
            }
            .padding()
            
            // Check button
            Button(action: {
                viewModel.check()
            }) {
                Text("Check")
                    .font(.title2)
                    .padding()
                    .frame(width: 100)
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(10)
            }
            
            Spacer()
        }.onAppear {
            viewModel.startNewGame()
        }.onChange(of: viewModel.isGameWon) { _, newValue in
            if newValue {
                gameSuccessHandler()
            }
        }.onChange(of: viewModel.isGameOver) { _, newValue in
            if newValue {
                gameOverHandler()
            }
        }
    }
        
}

#Preview {
    GameView(gameOverHandler: {}, gameSuccessHandler: {}, viewModel: GameViewModel())
}

