//
//  GameSuccessView.swift
//  MastermindGame
//
//  Created by Luong, D.H. (Dinh Hieu) on 13/08/2025.
//

import SwiftUI

struct GameSuccessView: View {
        
    // MARK: - Properties
    
    let restartHandler: () -> Void
    
    
    // MARK: - View
    
    var body: some View {
        Text("Congratulations! You win!")
        Button("Restart", action: restartHandler)
    }
}

#Preview {
    GameSuccessView(restartHandler: {})
}
