//
//  MockScheduler.swift
//  MastermindGame
//
//  Created by Luong, D.H. (Dinh Hieu) on 13/08/2025.
//

import Foundation
@testable import MastermindGame

final class MockScheduler: SchedulerProtocol {
    
    // MARK: - Private Properties
    
    private var block: (() -> Void)?
    
    // MARK: - SchedulerProtocol Methods
    
    func schedule(withTimeInterval timeInterval: TimeInterval, repeats: Bool, block: @escaping () -> Void) {
        self.block = block
    }
    
    func invalidate() {
        // Do nothing
    }
    
    // MARK: - Public Methods
    
    func manuallyTrigger() {
        block?()
    }    
}
