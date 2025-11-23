//
//  StatusViewEnums.swift
//
//  Created by Moamen on 04/02/2024.
//

import Foundation

/// StatusView sizes
public enum StatusViewSize: String {
    case large
    case small
}

/// StatusView Status
public enum StatusViewStatus: String {
    case erroring
    case pending
    case reviewed
    case edited
    case successed
    case closed
}
