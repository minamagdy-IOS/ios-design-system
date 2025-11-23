//
//  StatusViewSizes.swift
//
//  Created by Moamen on 04/02/2024.
//

import UIKit
import UtilitiesKit

class StatusViewLargeSize: StatusViewSizeProtocol {
    var height: CGFloat = 32.0
    var font: UIFont = .Body6
    var cornerRadius: CGFloat = 6.0
}

class StatusViewSmallSize: StatusViewSizeProtocol {
    var height: CGFloat = 24.0
    var font: UIFont = .Body6
    var cornerRadius: CGFloat = 4.0
}
