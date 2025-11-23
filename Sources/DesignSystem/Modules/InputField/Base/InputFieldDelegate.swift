//
//  InputFieldDelegate.swift
//
//  Created by Moamen on 06/03/2023.
//

import Foundation

public protocol InputFieldDelegate: AnyObject {
    func beginEditing(view: InputFieldView)
    func endEditing(view: InputFieldView)
    func textFieldChanged(with text: String?, view: InputFieldView)
}

public protocol DropDownMultiSelectInputFieldViewDelegate: AnyObject {
    func selectedTap(tap: TabViewModel?)
    func selectedItems(items: [DropDownItemViewModel]?)
}

public extension DropDownMultiSelectInputFieldViewDelegate {
    func selectedTap(tap: TabViewModel?) {}
    func selectedItems(items: [DropDownItemViewModel]?) {}
}

public protocol MultipleInputsInputFieldViewDelegate: AnyObject {
    func endEditing(view: MultipleInputsInputFieldView)
    func didTapDeleteItemAction(item: String?)
}

public extension MultipleInputsInputFieldViewDelegate {
    func endEditing(view: MultipleInputsInputFieldView) {}
    func didTapDeleteItemAction(item: String?) {}
}

public extension InputFieldDelegate {
    func beginEditing(view: InputFieldView) {}
    func endEditing(view: InputFieldView) {}
    func textFieldChanged(with text: String?, view: InputFieldView) {}
}
