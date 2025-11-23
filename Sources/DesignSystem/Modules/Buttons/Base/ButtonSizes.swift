//
//  ButtonSizes.swift
//
//  Created by Moamen on 01/03/2023.
//

import UIKit
import UtilitiesKit

class ButtonLargeSize: ButtonSizeProtocol {
    var height: CGFloat = 48
    var font: UIFont = .Button1
}

class ButtonMediumSize: ButtonSizeProtocol {
    var height: CGFloat = 48
    var font: UIFont = .Button2
}

class ButtonSmallSize: ButtonSizeProtocol {
    var height: CGFloat = 40
    var font: UIFont = .H2
}

class ButtonXSmallSize: ButtonSizeProtocol {
    var height: CGFloat = 40
    var font: UIFont = .Button2
}
