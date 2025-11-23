//
//  ButtonPrimaryStatuses.swift
//
//  Created by Moamen on 01/03/2023.
//

import UtilitiesKit
import UIKit

class ButtonPrimaryEnabledStatus: ButtonStatusProtocol {
    var status: ButtonStatus = .enabled
    var backgroundColor: UIColor = .primaryColor
    var textColor: UIColor = .whiteColor
    var borderColor: UIColor = .primaryColor
    var loadingAnimationColor: UIColor = .whiteColor
}

class ButtonPrimaryDisabledStatus: ButtonStatusProtocol {
    var status: ButtonStatus = .disabled
    var backgroundColor: UIColor = .secondaryLightColor
    var textColor: UIColor = .textBodyColor
    var borderColor: UIColor = .secondaryLightColor
    var loadingAnimationColor: UIColor = .textBodyColor
}

class ButtonPrimaryDangerStatus: ButtonStatusProtocol {
    var status: ButtonStatus = .danger
    var backgroundColor: UIColor = .errorAlertColor
    var textColor: UIColor = .whiteColor
    var borderColor: UIColor = .errorAlertColor
    var loadingAnimationColor: UIColor = .whiteColor
}
