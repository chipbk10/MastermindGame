//
//  GameViewModelTests.swift
//  MastermindGame
//
//  Created by Luong, D.H. (Dinh Hieu) on 13/08/2025.
//

import XCTest
@testable import MastermindGame

final class GameViewModelTests: XCTestCase {
    
    func test_check_guessAllCorrect_shouldReturnAllGreens() {
        
        // assign
        let expectedCharacters: [Character] = ["R", "Y", "B", "G"]
        let provider = MockRandomCharactersProvider(randomCharacters: expectedCharacters)
        let viewModel = GameViewModel(randomCharactersProvider: provider)
        
        // act
        viewModel.startNewGame()
        viewModel.guessInput = ["R", "Y", "B", "G"]
        viewModel.check()
        
        // assert
        XCTAssertTrue(viewModel.isGameWon)                
    }
    
    func test_check_guessOneWrongPosition_shouldReturnOneOrange() {
        
        // assign
        let expectedCharacters: [Character] = ["R", "Y", "B", "G"]
        let provider = MockRandomCharactersProvider(randomCharacters: expectedCharacters)
        let viewModel = GameViewModel(randomCharactersProvider: provider)
        
        // act
        viewModel.startNewGame()
        viewModel.guessInput = ["R", "B", "B", "G"]
        viewModel.check()
        
        // assert
        XCTAssertTrue(viewModel.boxColors.contains(.orange))
    }
    
    func test_check_guessNotInRandomString_shouldReturnAtLeastOneRed() {
        
        // assign
        let expectedCharacters: [Character] = ["R", "Y", "B", "G"]
        let provider = MockRandomCharactersProvider(randomCharacters: expectedCharacters)
        let viewModel = GameViewModel(randomCharactersProvider: provider)
        
        // act
        viewModel.startNewGame()
        viewModel.guessInput = ["A", "Y", "B", "G"]
        viewModel.check()
        
        // assert
        XCTAssertTrue(viewModel.boxColors.contains(.red))
    }
    
    func test_startNewGame_shouldResetAll() {
        
        // assign
        let expectedCharacters: [Character] = ["R", "Y", "B", "G"]
        let provider = MockRandomCharactersProvider(randomCharacters: expectedCharacters)
        let viewModel = GameViewModel(randomCharactersProvider: provider)
        
        // act
        viewModel.startNewGame()
        
        // assert
        XCTAssertFalse(viewModel.isGameWon)
        XCTAssertFalse(viewModel.isGameOver)
        XCTAssertEqual(viewModel.guessInput, Array(repeating: "", count: GameViewModel.Constants.numberOfCharacters))
        XCTAssertEqual(viewModel.boxColors, Array(repeating: .gray, count: GameViewModel.Constants.numberOfCharacters))
        XCTAssertEqual(viewModel.remainingTime, 60)        
    }
    
    func test_startNewGame_guessOverTime_shouldReturnGameOver() {
        
        // assign
        let expectedCharacters: [Character] = ["R", "Y", "B", "G"]
        let charactersProvider = MockRandomCharactersProvider(randomCharacters: expectedCharacters)
        let scheduler = MockScheduler()
        let viewModel = GameViewModel(randomCharactersProvider: charactersProvider, scheduler: scheduler)
        
        // act
        viewModel.startNewGame()
        viewModel.remainingTime = 0
        scheduler.manuallyTrigger()
        
        // assert
        XCTAssertTrue(viewModel.isGameOver)
    }
    
}
