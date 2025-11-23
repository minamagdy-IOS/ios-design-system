//
//  SelectableViewStatusImplementation.swift
//  DesignSystem
//
//  Created by Moamen on 11/11/2024.
//

import UIKit
import UtilitiesKit

class SelectableViewSelectedStatus: SelectableViewStatusInterface {
    var status: SelectableViewStatus? = .selected
    var backgroundColor: UIColor = .clear
    var titleColor: UIColor = .textSubTitleColor
    var titleFont: UIFont = .Body3
}

class SelectableViewUnSelectedStatus: SelectableViewStatusInterface {
    var status: SelectableViewStatus? = .unSelected
    var backgroundColor: UIColor = .clear
    var titleColor: UIColor = .textSubTitleColor
    var titleFont: UIFont = .Body3
}

class SelectableViewErrorStatus: SelectableViewStatusInterface {
    var status: SelectableViewStatus? = .error
    var backgroundColor: UIColor = .clear
    var titleColor: UIColor = .errorAlertColor
    var titleFont: UIFont = .Body3
}
