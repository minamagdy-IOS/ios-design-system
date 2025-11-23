//
//  MessageSizes.swift
//
//  Created by Moamen on 31/01/2024.
//

import Foundation
import UIKit

class MessageLargeSize: MessageSizeProtocol {
    var imgSize: CGSize = CGSize(width: 250, height: 200)
    var titleFont: UIFont = .H2
    var subTitleFont: UIFont = .H7
}

class MessageMediumSize: MessageSizeProtocol {
    var imgSize: CGSize = CGSize(width: 164, height: 164)
    var titleFont: UIFont = .H2
    var subTitleFont: UIFont = .H7
}

class MessageCustomSize: MessageSizeProtocol {
    var imgSize: CGSize
    var titleFont: UIFont
    var subTitleFont: UIFont
    
    init(size: CGSize, titleFont: UIFont, subtitleFont: UIFont) {
        self.imgSize = size
        self.titleFont = titleFont
        self.subTitleFont = subtitleFont
    }
}
