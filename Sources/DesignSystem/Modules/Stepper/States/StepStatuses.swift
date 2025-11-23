//
//  StepStatuses.swift
//
//  Created by Moamen on 31/03/2024.
//

import UIKit
import UtilitiesKit

class UnvisitedStepStatus: StepStatusInterface {
    var leftSeperatorColor: UIColor = .borderColor
    var rightseperatorColor: UIColor = .borderColor
    var titleColor: UIColor = .textTitleColor
    var titleFont: UIFont = .Body3
}

class CurrentStepStatus: StepStatusInterface {
    var leftSeperatorColor: UIColor = .primaryColor
    var rightseperatorColor: UIColor = .borderColor
    var titleColor: UIColor = .primaryColor
    var titleFont: UIFont = .Body3
}

class VisitedStepStatus: StepStatusInterface {
    var leftSeperatorColor: UIColor = .primaryColor
    var rightseperatorColor: UIColor = .primaryColor
    var titleColor: UIColor = .primaryColor
    var titleFont: UIFont = .Body3
}
