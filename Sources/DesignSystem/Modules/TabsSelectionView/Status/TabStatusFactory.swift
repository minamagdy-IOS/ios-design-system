//
//  TabStatusFactory.swift
//
//  Created by Moamen on 12/10/2023.
//

import Foundation

class TabStatusFactory {
    func createTabStatus(for status: TabStatus) -> TabStatusInterface {
        switch status {
        case .error: return ErrorTabStatus()
        case .selected: return SelectedTabStatus()
        case .unSelected: return UnSelectedTabStatus()
        }
    }
}
