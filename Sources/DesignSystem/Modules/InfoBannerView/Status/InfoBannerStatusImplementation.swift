//
//  InfoBannerStatusImplementation.swift
//
//  Created by Moamen on 01/05/2024.
//

import UIKit
import UtilitiesKit

class InfoBannerDefaultStatus: InfoBannerStatusInterface {
    var titleColor: UIColor = .secondaryColor
    var borderColor: UIColor = .borderColor
    var backgroundColor: UIColor = .secondaryLightColor
}

class InfoBannerDisabledStatus: InfoBannerStatusInterface {
    var titleColor: UIColor = .textBodyColor
    var borderColor: UIColor = .grayEmptyColor2
    var backgroundColor: UIColor = .clear
}

class InfoBannerErrorStatus: InfoBannerStatusInterface {
    var titleColor: UIColor = .errorAlertColor
    var borderColor: UIColor = .borderColor
    var backgroundColor: UIColor = .errorLightAlertColor
}
