//
//  ButtonSecondaryStatuses.swift
//
//  Created by Moamen on 01/03/2023.
//

import UtilitiesKit
import UIKit

class ButtonSecondaryEnabledStatus: ButtonStatusProtocol {
    var status: ButtonStatus = .enabled
    var backgroundColor: UIColor = .secondaryColor
    var textColor: UIColor = .whiteColor
    var borderColor: UIColor = .secondaryColor
    var loadingAnimationColor: UIColor = .whiteColor
}

class ButtonSecondaryUnSelectedStatus: ButtonStatusProtocol {
    var status: ButtonStatus = .enabled
    var backgroundColor: UIColor = .grayEmptyColor1
    var textColor: UIColor = .textBodyColor
    var borderColor: UIColor = .grayEmptyColor1
    var loadingAnimationColor: UIColor = .textBodyColor
}

class ButtonSecondaryDisabledStatus: ButtonStatusProtocol {
    var status: ButtonStatus = .disabled
    var backgroundColor: UIColor = .secondaryLightColor
    var textColor: UIColor = .textBodyColor
    var borderColor: UIColor = .secondaryLightColor
    var loadingAnimationColor: UIColor = .textBodyColor
}

class ButtonSecondaryDangerStatus: ButtonStatusProtocol {
    var status: ButtonStatus = .danger
    var backgroundColor: UIColor = .errorAlertColor
    var textColor: UIColor = .whiteColor
    var borderColor: UIColor = .errorAlertColor
    var loadingAnimationColor: UIColor = .whiteColor
}
