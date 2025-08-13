//
//  MastermindGameUITests.swift
//  MastermindGameUITests
//
//  Created by Luong, D.H. (Dinh Hieu) on 13/08/2025.
//

import XCTest

final class MastermindGameUITests: XCTestCase {
        
    @MainActor
    func test_shouldShowGameView_fromBeginning() throws {
        
        // assign
        let app = XCUIApplication()
        
        // act
        app.launch()

        // assert
        XCTAssertTrue(app.staticTexts["Mastermind Game"].exists)
    }    
}
