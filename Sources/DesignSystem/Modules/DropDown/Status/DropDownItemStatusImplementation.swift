//
//  DropDownItemStatusImplementation.swift
//
//  Created by Moamen on 28/04/2024.
//

import UIKit
import UtilitiesKit

class SelectedItemStatus: DropDownItemStatusInterface {
    var backgroundColor: UIColor = .secondaryColor
    var borderColor: UIColor = .secondaryColor
    var titleColor: UIColor = .whiteColor
    var titleFont: UIFont = .H7
}

class UnSelectedItemStatus: DropDownItemStatusInterface {
    var backgroundColor: UIColor = .whiteColor
    var borderColor: UIColor = .borderColor
    var titleColor: UIColor = .textTitleColor
    var titleFont: UIFont = .H7
}
