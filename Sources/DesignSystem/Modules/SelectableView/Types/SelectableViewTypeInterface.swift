//
//  SelectableViewTypeInterface.swift
//  DesignSystem
//
//  Created by Moamen on 11/11/2024.
//

import UIKit

/// SelectableView Type interface
protocol SelectableViewTypeInterface {
    var selectedImage: UIImage? { get }
    var type: SelectableViewType? { get }
    var unSelectedImage: UIImage? { get }
}
