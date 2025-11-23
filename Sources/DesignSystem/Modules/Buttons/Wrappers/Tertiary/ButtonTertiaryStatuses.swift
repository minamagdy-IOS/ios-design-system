//
//  ButtonTertiaryStatuses.swift
//
//  Created by Moamen on 01/03/2023.
//

import UtilitiesKit
import UIKit

class ButtonTertiaryEnabledStatus: ButtonStatusProtocol {
    var status: ButtonStatus = .enabled
    var backgroundColor: UIColor = .whiteColor
    var textColor: UIColor = .primaryColor
    var borderColor: UIColor = .primaryColor
    var loadingAnimationColor: UIColor = .primaryColor
}

class ButtonTertiaryDisabledStatus: ButtonStatusProtocol {
    var status: ButtonStatus = .disabled
    var backgroundColor: UIColor = .whiteColor
    var textColor: UIColor = .textBodyColor
    var borderColor: UIColor = .borderColor
    var loadingAnimationColor: UIColor = .textBodyColor
}

class ButtonTertiaryDangerStatus: ButtonStatusProtocol {
    var status: ButtonStatus = .danger
    var backgroundColor: UIColor = .whiteColor
    var textColor: UIColor = .errorAlertColor
    var borderColor: UIColor = .errorAlertColor
    var loadingAnimationColor: UIColor = .errorAlertColor
}
