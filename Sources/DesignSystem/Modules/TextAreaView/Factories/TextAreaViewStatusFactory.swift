//
//  TextAreaViewStatusFactory.swift
//
//  Created by Moamen on 05/05/2024.
//

import Foundation

class TextAreaViewStatusFactory {
    func createStatus(for state: TextAreaViewStatuses) -> TextAreaViewStatusProtocol {
        switch state {
        case .default: return TextAreaViewDefaultStatus()
        case .writing: return TextAreaViewWritingStatus()
        case .disable: return TextAreaViewDisableStatus()
        case .success: return TextAreaViewSuccessStatus()
        case .error: return TextAreaViewErrorStatus()
        }
    }
}
