//
//  StatusViewSizeFactory.swift
//
//  Created by Moamen on 04/02/2024.
//

import Foundation

class StatusViewSizeFactory {
    func createSize(for size: StatusViewSize) -> StatusViewSizeProtocol {
        switch size {
        case .large: return StatusViewLargeSize()
        case .small: return StatusViewSmallSize()
        }
    }
}
