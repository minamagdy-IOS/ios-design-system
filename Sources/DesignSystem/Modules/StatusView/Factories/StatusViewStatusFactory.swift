//
//  StatusViewStatusFactory.swift
//
//  Created by Moamen on 04/02/2024.
//

import Foundation

class StatusViewStatusFactory {
    func createStatus(for state: StatusViewStatus) -> StatusViewStatusProtocol {
        switch state {
        case .erroring:
            return StatusViewErroringStatus()
        case .pending:
            return StatusViewPendingStatus()
        case .reviewed:
            return StatusViewReviewedStatus()
        case .edited:
            return StatusViewEditedStatus()
        case .successed:
            return StatusViewSuccessedStatus()
        case .closed:
            return StatusViewClosedStatus()
        }
    }
}
