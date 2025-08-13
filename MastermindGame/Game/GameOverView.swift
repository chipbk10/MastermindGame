//
//  GameOverView.swift
//  MastermindGame
//
//  Created by Luong, D.H. (Dinh Hieu) on 13/08/2025.
//
import SwiftUI

struct GameOverView: View {
    
    // MARK: - Properties
    
    let restartHandler: () -> Void
        
    // MARK: - View
    
    var body: some View {
        Text("Game Over")
        Button("Restart", action: restartHandler)
    }
}

#Preview {
    GameOverView(restartHandler: {})
}
