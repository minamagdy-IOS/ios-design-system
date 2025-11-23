//
//  StatusViewStatuses.swift
//
//  Created by Moamen on 04/02/2024.
//

import UIKit
import UtilitiesKit

class StatusViewErroringStatus: StatusViewStatusProtocol {
    var backgroundColor: UIColor = .errorLightAlertColor
    var titleColor: UIColor = .errorAlertColor
    var borderColor: UIColor = .errorLightAlertColor
}

class StatusViewPendingStatus: StatusViewStatusProtocol {
    var backgroundColor: UIColor = .pendingLightAlertColor
    var titleColor: UIColor = .pendingAlertColor
    var borderColor: UIColor = .pendingLightAlertColor
}

class StatusViewReviewedStatus: StatusViewStatusProtocol {
    var backgroundColor: UIColor = .secondaryLightColor
    var titleColor: UIColor = .reviewsAlertColor
    var borderColor: UIColor = .secondaryLightColor
}

class StatusViewEditedStatus: StatusViewStatusProtocol {
    var backgroundColor: UIColor = .editLightAlertColor
    var titleColor: UIColor = .editAlertColor
    var borderColor: UIColor = .editLightAlertColor
}

class StatusViewSuccessedStatus: StatusViewStatusProtocol {
    var backgroundColor: UIColor = .successLightAlertColor
    var titleColor: UIColor = .successAlertColor
    var borderColor: UIColor = .successLightAlertColor
}

class StatusViewClosedStatus: StatusViewStatusProtocol {
    var backgroundColor: UIColor = .closedLightAlertColor
    var titleColor: UIColor = .closedAlertColor
    var borderColor: UIColor = .closedLightAlertColor
}
