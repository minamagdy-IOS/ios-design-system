//
//  IBANInputFieldView.swift
//
//  Created by Moamen on 04/06/2024.
//

import UIKit
import UtilitiesKit

public class IBANInputFieldView: InputFieldView {
    // MARK: - Properties
    public var charactersLimit: Int = 24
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

    public var keyboardType: UIKeyboardType = .numbersAndPunctuation {
        willSet {
            textField.keyboardType = newValue
        }
    }

    override var inputFieldPlaceholder: String? {
        didSet {
            textField.attributedPlaceholder = NSAttributedString(string: inputFieldPlaceholder ?? "", attributes: [NSAttributedString.Key.foregroundColor: UIColor.textBodyColor, .font: UIFont.Body2])
        }
    }

    // MARK: - Initializers
    public init(title: String? = nil, attributedTitle: NSAttributedString? = nil, placeholder: String? = nil, hintMessage: String? = nil, charactersLimit: Int = 24, keyboardType: UIKeyboardType = .numbersAndPunctuation, isRequired: Bool = false) {
        self.charactersLimit = charactersLimit
        super.init()
        inputFieldTitle = title
        inputFieldMessage = hintMessage
        inputFieldIsRequired = isRequired
        inputFieldPlaceholder = placeholder
        textField.keyboardType = keyboardType
        inputFieldAttributedTitle = attributedTitle
        setupAppearance()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: - Private Methods
    private func setupAppearance() {
        viewModel = InputFieldViewModel(
            inputFieldFont: .H7,
            inputFieldTextColor: UIColor.textTitleColor,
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
        textField.text?.removeAll()
        textField.becomeFirstResponder()
    }
    
    // MARK: - Public Methods
    override func textFieldChanged(with text: String?) {
        guard let text = text else { return }
        textField.text = formatIBANText(text: text)
    }

    private func formatIBANText(text: String) -> String {
        let cleanText = text.removeSpecialChars()
        var formattedText = ""
        for (index, char) in cleanText.enumerated() {
            if index > 1 && (index - 2) % 4 == 0 {
                formattedText += "  "
            }
            formattedText.append(char)
            if formattedText.removeSpecialChars().count >= charactersLimit {
                break
            }
        }
        return formattedText
    }

    override public func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        guard let currentText = textField.text else { return true }
        let newText = (currentText as NSString).replacingCharacters(in: range, with: string)
        return newText.removeSpecialChars().count <= charactersLimit
    }
}
