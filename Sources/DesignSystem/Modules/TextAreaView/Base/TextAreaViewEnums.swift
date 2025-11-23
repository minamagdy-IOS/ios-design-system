//
//  TextAreaViewEnums.swift
//
//  Created by Moamen on 05/05/2024.
//

import Foundation

/// TextAreaView Statuses
public enum TextAreaViewStatuses {
    case `default`
    case writing
    case disable
    case error(message: String? = nil)
    case success(message: String? = nil)
}
