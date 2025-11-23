//
//  ButtonProtocols.swift
//
//  Created by Moamen on 01/03/2023.
//

import UIKit

/// Button size interface
protocol ButtonSizeProtocol {
    var height: CGFloat { get }
    var font: UIFont { get }
}

/// Button theme interface
protocol ButtonThemeProtocol {
    var theme: ButtonTheme { get }
    var borderWidth: CGFloat { get }
    var cornerRadius: CGFloat { get }
}

/// Button Status interface
protocol ButtonStatusProtocol {
    var status: ButtonStatus { get }
    var backgroundColor: UIColor { get }
    var textColor: UIColor { get }
    var borderColor: UIColor { get }
    var loadingAnimationColor: UIColor { get }
}
