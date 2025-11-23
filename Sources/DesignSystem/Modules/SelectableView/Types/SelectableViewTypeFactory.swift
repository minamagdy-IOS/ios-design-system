//
//  SelectableViewTypeFactory.swift
//  DesignSystem
//
//  Created by Moamen on 11/11/2024.
//

import Foundation

class SelectableViewTypeFactory {
    func createType(for type: SelectableViewType) -> SelectableViewTypeInterface {
        switch type {
        case .checkBox: return SelectableViewCheckBoxType()
        case .radioButton: return SelectableViewRadioButtonType()
        case .custom(let selectedImage, let unSelectedImage): return SelectableViewCustomType(selectedImage: selectedImage, unSelectedImage: unSelectedImage)
        }
    }
}
