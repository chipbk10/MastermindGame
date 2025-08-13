//
//  Scheduler.swift
//  MastermindGame
//
//  Created by Luong, D.H. (Dinh Hieu) on 13/08/2025.
//

import Foundation

protocol SchedulerProtocol {
    func schedule(withTimeInterval timeInterval: TimeInterval, repeats: Bool, block: @escaping () -> Void)
    func invalidate()
}

final class Scheduler: SchedulerProtocol {
    
    // MARK: - Private Properties
    
    private var timer: Timer?
    
    // MARK: - TimerProviding Methods
    
    func schedule(withTimeInterval timeInterval: TimeInterval, repeats: Bool, block: @escaping () -> Void) {
        timer = Timer.scheduledTimer(withTimeInterval: timeInterval, repeats: repeats) { _ in
            block()
        }
    }
    
    func invalidate() {
        timer?.invalidate()
    }
}
