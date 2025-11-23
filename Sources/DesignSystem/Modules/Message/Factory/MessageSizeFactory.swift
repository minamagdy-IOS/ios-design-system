//
//  MessageSizeFactory.swift
//
//  Created by Moamen on 31/01/2024.
//

import Foundation
import UIKit

public enum MessageSize {
    case large
    case medium
    case custom(size: CGSize, titleFont: UIFont, subtitleFont: UIFont)
}

class MessageSizeFactory {
    init() {}
    func createSize(for size: MessageSize) -> MessageSizeProtocol {
        switch size {
        case .large: return MessageLargeSize()
        case .medium: return MessageMediumSize()
        case .custom(size: let size, titleFont: let titleFont, subtitleFont: let subtitileFont):
            return MessageCustomSize(size: size, titleFont: titleFont, subtitleFont: subtitileFont)
        }
    }
}
