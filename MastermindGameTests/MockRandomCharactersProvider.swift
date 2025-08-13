//
//  MockRandomCharactersProvider.swift
//  MastermindGame
//
//  Created by Luong, D.H. (Dinh Hieu) on 13/08/2025.
//

@testable import MastermindGame

struct MockRandomCharactersProvider: RandomCharactersProviding {
    
    var randomCharacters: [Character] = []
    
    func generate(length: Int) -> [Character] {
        return randomCharacters
    }
}
