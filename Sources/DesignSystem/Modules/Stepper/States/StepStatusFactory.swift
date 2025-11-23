//
//  StepStatusFactory.swift
//
//  Created by Moamen on 31/03/2024.
//

import Foundation

class StepStatusFactory {
    func createStatus(for status: StepStatus) -> StepStatusInterface {
        switch status {
        case .Unvisited: return UnvisitedStepStatus()
        case .Current: return CurrentStepStatus()
        case .Visited: return VisitedStepStatus()
        }
    }
}
