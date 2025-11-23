//
//  MultipleInputFieldView.swift
//  DesignSystem
//
//  Created by Moamen on 13/11/2024.
//

import UIKit
import UtilitiesKit

public class MultipleInputFieldView: InputFieldView {
    // MARK: - Public Properties
    public var bottomSheetViewHeight: CGFloat = 320
    public var inputViewSheetPlaceholder: String? = "input_view_bottom_sheet_controller_placeholder_key".localized
    public var inputViewSheetActionTitle: String? = "input_view_bottom_sheet_controller_confirm_button_key".localized
    public var dataSource: [String] = []
    public var title: String? {
        didSet {
            inputFieldTitle = title
        }
    }

    public var attributedTitle: NSAttributedString? {
        didSet {
            inputFieldAttributedTitle = attributedTitle
        }
    }

    public var placeholder: String? {
        didSet {
            inputFieldPlaceholder = placeholder
        }
    }

    public var isRequired: Bool = false {
        didSet {
            inputFieldIsRequired = isRequired
        }
    }

    // MARK: - Initializers
    public init(title: String? = nil, attributedTitle: NSAttributedString? = nil, placeholder: String? = nil, hintMessage: String? = nil, isRequired: Bool = false) {
        super.init()
        inputFieldTitle = title
        inputFieldMessage = hintMessage
        inputFieldIsRequired = isRequired
        inputFieldPlaceholder = placeholder
        inputFieldAttributedTitle = attributedTitle
        textField.isUserInteractionEnabled = false
        setupAppearance()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Private Methods
    private func setupAppearance() {
        viewModel = InputFieldViewModel(
            inputFieldFont: .H7,
            inputFieldTextColor: UIColor.textSubTitleColor,
            inputFieldDisabledTextColor: UIColor.textBodyColor,
            inputFieldMessageFont: .Body3,
            inputFieldErrorTintColor: UIColor.errorAlertColor,
            inputFieldSuccessTintColor: UIColor.primaryColor,
            borderColor: UIColor.secondaryLightColor,
            borderDisabledColor: UIColor.secondaryLightColor,
            borderColorWhileWriting: UIColor.primaryColor,
            rightIconImage: UIImage(named: "input_field_add_icon", in: .module, compatibleWith: nil),
            textAlignment: Util.isLanguageArabic ? .right : .left)
        isRightButtonAppear = true
    }

    override func rightImageViewDidTap() {
        super.rightImageViewDidTap()
        didShowDropDownBottomSheet()
        textField.becomeFirstResponder()
    }

    override func textFieldChanged(with text: String?) {}
    
    override func didEndEditing() {
        super.didEndEditing()
        isRightButtonAppear = true
    }

    public override func changeState(to state: InputFieldStateType) {
        super.changeState(to: state)
        switch state {
        case .disabled:
            rightIcon = viewModel?.rightIconImage?.withTintColor(viewModel?.inputFieldDisabledTextColor ?? .textBodyColor)
            isRightButtonAppear = true
        default:
            rightIcon = viewModel?.rightIconImage
            isRightButtonAppear = true
        }
    }

    func didShowDropDownBottomSheet() {
        guard let controller = UIApplication.topViewController() else { return }
        let inputViewSheet = InputViewBottomSheetController()
        inputViewSheet.delegate = self
        inputViewSheet.fieldTitle = title
        inputViewSheet.placeholder = inputViewSheetPlaceholder
        inputViewSheet.actionButtonTitle = inputViewSheetActionTitle
        let sheetController = BottomSheetViewController(
            viewController: inputViewSheet)
        sheetController.present(in: controller, size: .fixed(bottomSheetViewHeight))
    }
}

// MARK: - DropDown Delegate
extension MultipleInputFieldView: InputViewBottomSheetControllerDelegate {
    public func didEndEditing(with text: String?) {
        guard let text = text?.trimmed(), !(dataSource.contains(text)) else { return }
        dataSource.append(text)
        delegate?.endEditing(view: self)
    }
}
