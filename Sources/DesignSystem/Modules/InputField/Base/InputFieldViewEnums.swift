//
//  InputFieldViewEnums.swift
//
//  Created by Moamen on 28/04/2024.
//

import Foundation

public enum InputFieldStateType: Equatable {
    case `default`
    case disabled
    case error(message: String? = nil)
    case success(message: String? = nil)
}
