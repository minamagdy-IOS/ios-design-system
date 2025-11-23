//
//  SelectableViewStatusFactory.swift
//  DesignSystem
//
//  Created by Moamen on 11/11/2024.
//

import Foundation

class SelectableViewStatusFactory {
    func createStatus(for status: SelectableViewStatus) -> SelectableViewStatusInterface {
        switch status {
        case .selected: return SelectableViewSelectedStatus()
        case .unSelected: return SelectableViewUnSelectedStatus()
        case .error: return SelectableViewErrorStatus()
        }
    }
}
