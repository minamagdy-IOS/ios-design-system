//
//  ButtonStatusFactory.swift
//
//  Created by Moamen on 01/03/2023.
//

import Foundation

class ButtonStatusFactory {
    
    init() {}
    
    func createStatus(for status: ButtonStatus, and type: ButtonTheme) -> ButtonStatusProtocol {
        switch status {
        case .enabled:
            switch type {
            case .primary:
                return ButtonPrimaryEnabledStatus()
            case .secondary:
                return ButtonSecondaryEnabledStatus()
            case .tertiary:
                return ButtonTertiaryEnabledStatus()
            case .text:
                return ButtonTextEnabledStatus()
            }
        case .unSelected:
            switch type {
            case .primary:
                return ButtonPrimaryEnabledStatus()
            case .secondary:
                return ButtonSecondaryUnSelectedStatus()
            case .tertiary:
                return ButtonTertiaryEnabledStatus()
            case .text:
                return ButtonTextEnabledStatus()
            }
        case .disabled:
            switch type {
            case .primary: return ButtonPrimaryDisabledStatus( )
            case .secondary: return ButtonSecondaryDisabledStatus()
            case .tertiary: return ButtonTertiaryDisabledStatus()
            case .text:  return ButtonTextDisabledStatus()
            }
        case .danger:
            switch type {
            case .primary: return ButtonPrimaryDangerStatus()
            case .secondary: return ButtonSecondaryDangerStatus()
            case .tertiary: return ButtonTertiaryDangerStatus()
            case .text: return ButtonTextDangerStatus()
            }
        }
    }
}
