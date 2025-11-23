//
//  SelectableViewTypeImplementation.swift
//  DesignSystem
//
//  Created by Moamen on 11/11/2024.
//

import UIKit
import UtilitiesKit

class SelectableViewCheckBoxType: SelectableViewTypeInterface {
    var type: SelectableViewType? = .checkBox
    var selectedImage: UIImage? =  UIImage(
        named: "selectable_view_check_box_selected_icon",
        in: .module,
        compatibleWith: nil)?.flipImageToEnglish()
    var unSelectedImage: UIImage? = UIImage(
        named: "selectable_view_check_box_unSelected_icon",
        in: .module,
        compatibleWith: nil)?.flipImageToEnglish()
}

class SelectableViewRadioButtonType: SelectableViewTypeInterface {
    var type: SelectableViewType? = .radioButton
    var selectedImage: UIImage? =  UIImage(
        named: "selectable_view_radio_button_selected_icon",
        in: .module,
        compatibleWith: nil)?.flipImageToEnglish()
    var unSelectedImage: UIImage? = UIImage(
        named: "selectable_view_radio_button_unSelected_icon",
        in: .module,
        compatibleWith: nil)?.flipImageToEnglish()
}

class SelectableViewCustomType: SelectableViewTypeInterface {
    var type: SelectableViewType? = .custom()
    var selectedImage: UIImage?
    var unSelectedImage: UIImage?

    init(selectedImage: UIImage?, unSelectedImage: UIImage?) {
        self.selectedImage = selectedImage
        self.unSelectedImage = unSelectedImage
    }
}
