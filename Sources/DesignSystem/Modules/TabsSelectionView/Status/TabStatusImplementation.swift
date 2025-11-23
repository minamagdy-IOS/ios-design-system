//
//  TabStatusImplementation.swift
//
//  Created by Moamen on 12/10/2023.
//

import UIKit
import UtilitiesKit

class ErrorTabStatus: TabStatusInterface {
    var backgroundColor: UIColor = .whiteColor
    var titleColor: UIColor = .textTitleColor
    var titleFont: UIFont = .Body3
    var cornerRadius: CGFloat = 8
    var borderColor: UIColor = .errorAlertColor
}

class SelectedTabStatus: TabStatusInterface {
    var backgroundColor: UIColor = .primaryColor
    var titleColor: UIColor = .whiteColor
    var titleFont: UIFont = .Body3
    var cornerRadius: CGFloat = 8
    var borderColor: UIColor = .primaryColor
}

class UnSelectedTabStatus: TabStatusInterface {
    var backgroundColor: UIColor = .whiteColor
    var titleColor: UIColor = .textTitleColor
    var titleFont: UIFont = .Body3
    var cornerRadius: CGFloat = 8
    var borderColor: UIColor = .borderColor
}
