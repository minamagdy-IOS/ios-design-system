//
//  TextAreaViewProtocols.swift
//
//  Created by Moamen on 05/05/2024.
//

import Foundation
import UIKit

/// TextAreaView Status interface
protocol TextAreaViewStatusProtocol {
    var titleColor: UIColor { get }
    var titleFont: UIFont { get }
    var tintColor: UIColor { get }
    var borderColor: UIColor { get }
    var textViewColor: UIColor { get }
    var isTextViewEnabled: Bool { get }
    var textViewFont: UIFont { get }
    var textViewTintColor: UIColor { get }
    var backgroundColor: UIColor { get }
    var messageFont: UIFont { get }
}

public protocol TextAreaViewDelegate: AnyObject {
    func beginEditing(view: TextAreaView)
    func endEditing(view: TextAreaView)
    func textAreaChanged(with text: String?, view: TextAreaView)
}

public extension TextAreaViewDelegate {
    func textAreaChanged(with text: String?, view: TextAreaView) {}
}
