//
//  DropDownItemStatusFactory.swift
//
//  Created by Moamen on 28/04/2024.
//

import Foundation

class DropDownItemStatusFactory {
    func createItemStatus(for status: DropDownItemStatus) -> DropDownItemStatusInterface {
        switch status {
        case .selected: return SelectedItemStatus()
        case .unSelected: return UnSelectedItemStatus()
        }
    }
}
