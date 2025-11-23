//
//  SimpleInputFieldView.swift
//
//  Created by Moamen on 02/03/2023.
//

import UIKit
import UtilitiesKit

public class SimpleInputFieldView: InputFieldView {
    // MARK: - Properties
    public var charactersLimit: Int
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

    public var keyboardType: UIKeyboardType = .default {
        willSet {
            textField.keyboardType = newValue
        }
    }

    // MARK: - Initializers
    public init(title: String? = nil, attributedTitleText: NSAttributedString? = nil, placeholder: String? = nil, hintMessage: String? = nil, charactersLimit: Int = .max, keyboardType: UIKeyboardType = .default, isRequired: Bool = false) {
        self.charactersLimit = charactersLimit
        super.init()
        inputFieldTitle = title
        inputFieldMessage = hintMessage
        inputFieldIsRequired = isRequired
        inputFieldPlaceholder = placeholder
        textField.keyboardType = keyboardType
        attributedTitle = attributedTitleText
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
            rightIconImage: UIImage(named: "clearSearch_icon", in: .module, compatibleWith: nil),
            textAlignment: Util.isLanguageArabic ? .right : .left)
    }

    override func rightImageViewDidTap() {
        super.rightImageViewDidTap()
        switch inputFieldState {
        case .disabled:
            break
        default:
            textField.text?.removeAll()
            textField.becomeFirstResponder()
        }
    }
    
    // MARK: - Public Methods
    public override func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        let currentString: NSString = (textField.text ?? "") as NSString
        let newString: NSString =
        currentString.replacingCharacters(in: range, with: string) as NSString
        return newString.length <= charactersLimit
    }
}
