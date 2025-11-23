//
//  TabStatusInterface.swift
//  
//  Created by Moamen on 12/10/2023.
//

import UIKit

public protocol TabStatusInterface {
    var backgroundColor: UIColor { get }
    var titleColor: UIColor { get }
    var titleFont: UIFont { get }
    var cornerRadius: CGFloat { get }
    var borderColor: UIColor { get }
}
