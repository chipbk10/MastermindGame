//
//  GameCoordinator.swift
//  MastermindGame
//
//  Created by Luong, D.H. (Dinh Hieu) on 13/08/2025.
//

import UIKit
import SwiftUI

final class GameCoordinator {
    
    // MARK: - Private Properties
    
    private let navigationController: UINavigationController
    
    // MARK: - Inits
    
    init(navigationController: UINavigationController) {
        self.navigationController = navigationController
    }
    
    // MARK: - Public Methods
    
    func start() {
        showGameView()
    }
    
    // MARK: - Private Methods
    
    private func showGameView(){
        let viewModel = GameViewModel()
        let view = GameView(gameOverHandler: { [weak self] in
            
            self?.showGameOverView()
            
        }, gameSuccessHandler: { [weak self] in
            
            self?.showGameSuccessView()
            
        }, viewModel: viewModel)
        
        let viewController = UIHostingController(rootView: view)
        viewController.title = "Mastermind Game"
        navigationController.pushViewController(viewController, animated: false)
    }
    
    private func showGameOverView() {
        let view = GameOverView { [weak self] in
            self?.resetGame()
        }
        let viewController = UIHostingController(rootView: view)
        navigationController.pushViewController(viewController, animated: true)
    }
    
    private func showGameSuccessView() {
        let view = GameSuccessView { [weak self] in
            self?.resetGame()
        }
        let viewController = UIHostingController(rootView: view)
        navigationController.pushViewController(viewController, animated: true)
    }
    
    private func resetGame() {
        navigationController.popToRootViewController(animated: true)
    }
}
