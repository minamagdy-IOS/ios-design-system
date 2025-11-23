//
//  SelectableViewStatusInterface.swift
//  DesignSystem
//
//  Created by Moamen on 11/11/2024.
//

import UIKit

/// SelectableView Status interface
protocol SelectableViewStatusInterface {
    var titleColor: UIColor { get }
    var titleFont: UIFont { get }
    var status: SelectableViewStatus? { get }
    var backgroundColor: UIColor { get }
}
