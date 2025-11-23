//
//  TextAreaViewStatuses.swift
//
//  Created by Moamen on 05/05/2024.
//

import UIKit
import UtilitiesKit

class TextAreaViewDefaultStatus: TextAreaViewStatusProtocol {
    var titleColor: UIColor = .textTitleColor
    var titleFont: UIFont = .H7
    var tintColor: UIColor = .secondaryLightColor
    var borderColor: UIColor = .secondaryLightColor
    var textViewColor: UIColor = .textTitleColor
    var isTextViewEnabled: Bool = true
    var textViewFont: UIFont = .Body3
    var textViewTintColor: UIColor = .secondaryLightColor
    var backgroundColor: UIColor = .whiteColor
    var messageFont: UIFont = .Body3
}

class TextAreaViewWritingStatus: TextAreaViewStatusProtocol {
    var titleColor: UIColor = .textTitleColor
    var titleFont: UIFont = .H7
    var tintColor: UIColor = .primaryColor
    var borderColor: UIColor = .primaryColor
    var textViewColor: UIColor = .textTitleColor
    var isTextViewEnabled: Bool = true
    var textViewFont: UIFont = .Body3
    var textViewTintColor: UIColor = .primaryColor
    var backgroundColor: UIColor = .whiteColor
    var messageFont: UIFont = .Body3
}

class TextAreaViewSuccessStatus: TextAreaViewStatusProtocol {
    var titleColor: UIColor = .textTitleColor
    var titleFont: UIFont = .Body3
    var tintColor: UIColor = .primaryColor
    var borderColor: UIColor = .primaryColor
    var textViewColor: UIColor = .textTitleColor
    var isTextViewEnabled: Bool = true
    var textViewFont: UIFont = .Body3
    var textViewTintColor: UIColor = .primaryColor
    var backgroundColor: UIColor = .whiteColor
    var messageFont: UIFont = .Body4
}

class TextAreaViewErrorStatus: TextAreaViewStatusProtocol {
    var titleColor: UIColor = .textTitleColor
    var titleFont: UIFont = .Body3
    var tintColor: UIColor = .errorAlertColor
    var borderColor: UIColor = .errorAlertColor
    var textViewColor: UIColor = .textTitleColor
    var isTextViewEnabled: Bool = true
    var textViewFont: UIFont = .Body3
    var textViewTintColor: UIColor = .errorAlertColor
    var backgroundColor: UIColor = .whiteColor
    var messageFont: UIFont = .Body4
}

class TextAreaViewDisableStatus: TextAreaViewStatusProtocol {
    var titleColor: UIColor = .textTitleColor
    var titleFont: UIFont = .Body3
    var tintColor: UIColor = .secondaryLightColor
    var borderColor: UIColor = .secondaryLightColor
    var textViewColor: UIColor = .grayEmptyColor3
    var isTextViewEnabled: Bool = false
    var textViewFont: UIFont = .Body3
    var textViewTintColor: UIColor = .secondaryLightColor
    var backgroundColor: UIColor = .disableNavbarColor
    var messageFont: UIFont = .Body4
}
