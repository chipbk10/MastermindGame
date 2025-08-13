//
//  GameViewModel.swift
//  MastermindGame
//
//  Created by Luong, D.H. (Dinh Hieu) on 13/08/2025.
//

import SwiftUI

final class GameViewModel: ObservableObject {
    
    // MARK: - Public Properties
    
    @Published var isGameOver: Bool = false
    @Published var isGameWon: Bool = false
    @Published var guessInput: [String] = Array(repeating: "", count: Constants.numberOfCharacters)
    @Published var boxColors: [Color] = Array(repeating: .gray, count: Constants.numberOfCharacters)
    @Published var remainingTime: Int = 60
    
    // MARK: - Private Properties
    
    private var secretCharacterArray: [Character] = []
    private var secretCharacterSet: Set<Character> = []
    private let randomCharactersProvider: RandomCharactersProviding    
    private let scheduler: SchedulerProtocol
    
    // MARK: - Constants
    
    enum Constants {
        static let numberOfCharacters: Int = 4
        static let timeout: Int = 60
    }
    
    // MARK: - Init
    
    init(randomCharactersProvider: RandomCharactersProviding = RandomCharactersProvider(),
         scheduler: SchedulerProtocol = Scheduler()) {
        self.randomCharactersProvider = randomCharactersProvider
        self.scheduler = scheduler
    }
    
    // MARK: - Public Methods
    
    func startNewGame() {
        isGameWon = false
        isGameOver = false
        guessInput = Array(repeating: "", count: Constants.numberOfCharacters)
        boxColors = Array(repeating: .gray, count: Constants.numberOfCharacters)
        
        secretCharacterArray = randomCharactersProvider.generate(length: Constants.numberOfCharacters)
        secretCharacterSet = Set(secretCharacterArray)
        print(secretCharacterArray) // on console
        startTimer()
    }
    
    func check() {
        let characters = guessInput.map { $0.isEmpty ? "?" : $0.first! }
                
        for i in 0..<Constants.numberOfCharacters {
            boxColors[i] = check(guessedCharacter: characters[i], position: i)
        }
        if boxColors.allSatisfy({ $0 == .green }) {
            isGameWon = true
        }
    }
    
    // MARK: - Private Methods
    
    private func check(guessedCharacter: Character, position: Int) -> Color {
        guard secretCharacterSet.contains(guessedCharacter) else {
            return .red
        }
        guard guessedCharacter == secretCharacterArray[position] else {
            return .orange
        }
        return .green
    }
    
    private func startTimer() {
        remainingTime = Constants.timeout
        scheduler.invalidate()
        scheduler.schedule(withTimeInterval: 1.0, repeats: true) { [weak self] in
            guard let self else { return }
            
            guard remainingTime > 0 else {
                isGameOver = true
                scheduler.invalidate()
                return
            }
            
            remainingTime -= 1
        }        
    }
}
