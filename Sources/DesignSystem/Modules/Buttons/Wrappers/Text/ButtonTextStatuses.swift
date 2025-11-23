//
//  ButtonTextStatuses.swift
//
//  Created by Moamen on 01/03/2023.
//

import UtilitiesKit
import UIKit

class ButtonTextEnabledStatus: ButtonStatusProtocol {
    var status: ButtonStatus = .enabled
    var backgroundColor: UIColor = .clear
    var borderColor: UIColor = .clear
    var textColor: UIColor = .primaryColor
    var loadingAnimationColor: UIColor = .primaryColor
}

class ButtonTextDisabledStatus: ButtonStatusProtocol {
    var status: ButtonStatus = .disabled
    var backgroundColor: UIColor = .clear
    var textColor: UIColor = .naturalGrayDisabledColor
    var borderColor: UIColor = .clear
    var loadingAnimationColor: UIColor = .naturalGrayDisabledColor
}

class ButtonTextDangerStatus: ButtonStatusProtocol {
    var status: ButtonStatus = .danger
    var backgroundColor: UIColor = .clear
    var textColor: UIColor = .editAlertColor
    var borderColor: UIColor = .clear
    var loadingAnimationColor: UIColor = .editAlertColor
}
