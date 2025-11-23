//
//  SelectableViewDelegate.swift
//  DesignSystem
//
//  Created by Moamen on 11/11/2024.
//

import Foundation

public protocol SelectableViewDelegate: AnyObject {
    func didTapOnSelectableView(status: SelectableViewStatus?, view: SelectableView?)
}
