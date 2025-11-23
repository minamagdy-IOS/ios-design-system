//
//  SelectableViewStatus.swift
//  DesignSystem
//
//  Created by Moamen on 11/11/2024.
//

import UIKit

/// SelectableView Status
public enum SelectableViewStatus: String {
    case error
    case selected
    case unSelected
}

// SelectableView Types
public enum SelectableViewType {
    case checkBox
    case radioButton
    case custom(selectedImage: UIImage? = nil, unSelectedImage: UIImage? = nil)
}
