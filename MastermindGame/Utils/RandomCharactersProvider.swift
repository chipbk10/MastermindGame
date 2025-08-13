//
//  RandomStringProvider.swift
//  MastermindGame
//
//  Created by Luong, D.H. (Dinh Hieu) on 13/08/2025.
//

protocol RandomCharactersProviding {
    func generate(length: Int) -> [Character]
}

final class RandomCharactersProvider: RandomCharactersProviding {
    
    func generate(length: Int) -> [Character] {
        let uppercaseLetters = Array("ABCDEFGHIJKLMNOPQRSTUVWXYZ")
        var randomCharacters: [Character] = []
        
        for _ in 0..<length {
            let randomIndex: Int = Int.random(in: 0..<uppercaseLetters.count)
            randomCharacters.append(uppercaseLetters[randomIndex])
        }
        
        return randomCharacters
    }
}
