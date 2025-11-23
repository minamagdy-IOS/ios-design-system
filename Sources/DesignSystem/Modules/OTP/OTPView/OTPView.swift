//
//  OTPView.swift
//
//  Created by Moamen on 14/02/2023.
//

import UtilitiesKit
import UIKit

public class OTPView: UIStackView {
    
    //MARK: - Public Properties
    public var secureEntry: Bool = false
    public var shouldAllowIntermediateEditing: Bool = false
    public weak var delegate: OTPViewDelegate?
    
    //MARK: - Private Properties
    private var textFields: [OTPTextField] = [OTPTextField]()
    private var currentTag: Int = 1
    private var separatorSpace: CGFloat = 32
    private var fieldsCount: Int = 6
    private var cursorColor: UIColor = .primaryColor
    private var defaultBorderColor: UIColor = .borderColor
    private var errorBorderColor: UIColor = .errorAlertColor
    private var secureEntryData = [String]()
    
    //MARK: - Computed Properties
    lazy private var textFieldsStack: UIStackView = {
        let stack = UIStackView(frame: bounds)
        stack.axis = .horizontal
        stack.alignment = .fill
        stack.distribution = .fillEqually
        stack.spacing = separatorSpace
        return stack
    }()
    
    //MARK: - Initialization
    public init(fieldsCount: Int = 6, separatorSpace: CGFloat = 16) {
        super.init(frame: .zero)
        self.fieldsCount = fieldsCount
        self.separatorSpace = separatorSpace
        configure(fieldsCount: fieldsCount)
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
    }
    
    required init(coder: NSCoder) {
        super.init(coder: coder)
    }
    
}

//MARK: - Public Methods
extension OTPView {
    
    /// You must call configure after set OTPVIEW component  constraints
    public func configure(fieldsCount: Int = 4) {
        self.fieldsCount = fieldsCount
        layer.masksToBounds = true
        initializeOTPFields()
        layoutIfNeeded()
    }
    
    /// frist textField becomeFirstResponder
    public func _becomeFirstResponder() {
        (viewWithTag(1) as? OTPTextField)?.becomeFirstResponder()
    }
    
    /// Iterate over array to retern code in case if all fields entered
    /// - Returns: nil, String
    public func code() -> String? {
        let code = secureEntryData.joined().trimmed()
        if code.count != fieldsCount {
            return nil
        }
        return code
    }
    
    /// show error state to OTPFields and show error message
    public func invalidView() {
        showErrorState()
    }
    
    /// reset View to default state
    public func defaultState() {
        textFields.forEach{$0.setCursorColor(withColor: defaultBorderColor)}
    }
}

// MARK: - UITextField delegate methods
extension OTPView: UITextFieldDelegate {
    
    public func textFieldDidBeginEditing(_ textField: UITextField) {
        defaultState()
        guard let textField = textField as? OTPTextField else { return }
        textField.setCursorColor(withColor: cursorColor)
    }
    
    public func textFieldDidEndEditing(_ textField: UITextField) {
        textFields.forEach{$0.setCursorColor(withColor: defaultBorderColor)}
    }
    
    public func textFieldShouldBeginEditing(_ textField: UITextField) -> Bool {
        let shouldBeginEditing = delegate?.shouldBecomeFirstResponderForOTP?(otpTextFieldIndex: (textField.tag - 1)) ?? true
        if shouldBeginEditing {
            return isPreviousFieldsEntered(forTextField: textField)
        }
        return shouldBeginEditing
    }
    
    public func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        let replacedText = (textField.text as NSString?)?.replacingCharacters(in: range, with: string) ?? ""
        if replacedText.count >= 1 {
            secureEntryData[textField.tag - 1] = string
            updateTextField(field: textField, with: string)
            return updateOTPForward(field: textField, with: string)
        } else {
            return updateOTPBackward(currentField: textField)
        }
    }
    
}

// MARK: - Private Methods
extension OTPView {
    
    private func updatePreviousCurser(with tag: Int) {
        if tag > 1 {
            guard let prevField = textFieldsStack.arrangedSubviews[tag - 1] as? OTPTextField else { return }
            prevField.setCursorColor(withColor: defaultBorderColor)
        }
    }
    
    private func setupApperacne() {
        cursorColor = .primaryColor
        defaultBorderColor = .borderColor
        errorBorderColor = .errorAlertColor
    }
    
    private func initializeOTPFields() {
        secureEntryData.removeAll()
        textFields.removeAll()
        
        for index in stride(from: 0, to: fieldsCount, by: 1) {
            let oldOtpField = viewWithTag(index + 1) as? OTPTextField
            oldOtpField?.removeFromSuperview()
            let otpField = getOTPField(forIndex: index)
            if secureEntry {
                let tapGesture = UITapGestureRecognizer(target: self, action: #selector(self.textFieldDidTap))
                otpField.addGestureRecognizer(tapGesture)
            }
            textFieldsStack.addArrangedSubview(otpField)
            textFields.append(otpField)
            secureEntryData.append("")
        }
        
        textFieldsStack.semanticContentAttribute = .forceLeftToRight
        addArrangedSubview(textFieldsStack)
    }
    
    private func getOTPField(forIndex index: Int) -> OTPTextField {
        return configureField(for: index, with: .zero)
    }
    
    //MARK: - OTPFields states
    private func showErrorState() {
        textFields.forEach {
            if $0.text?.trimmed().isEmpty ?? false {
                $0.setCursorColor(withColor: errorBorderColor)
            }
        }
    }
    
    private func showFullState() {
        textFields.forEach{ $0.setCursorColor(withColor: cursorColor)}
    }
    
    private func deleteText(in textField: UITextField) {
        // If deleting the text, then move to previous text field if present
        secureEntryData[textField.tag - 1] = ""
        textField.text = ""
        textField.becomeFirstResponder()
        // Get the entered string
        getEnteredOTPString(isDeleted: true)
    }
    
    /// ConfigureField add the default initialization for OTPTextField
    /// - Parameters:
    ///   - index: currentIndex needed to add tag to textfield
    ///   - frame: by default .zero
    /// - Returns: OTPTextField_N  otpTextField view
    private func configureField(for index:Int, with frame: CGRect) -> OTPTextField {
        let otpField = OTPTextField(frame: frame)
        otpField.delegate = self
        otpField.tag = index + 1
        if secureEntry {
            otpField.textContentType = nil
        }
        otpField.isSecureTextEntry = secureEntry
        
        // Set input type for OTP fields
        otpField.keyboardType = .asciiCapableNumberPad
        
        // Set the border values if needed
        otpField.otpBorderColor = defaultBorderColor
        otpField.tintColor = UIColor.clear
        
        // Set the default background color when text not set
        otpField.backgroundColor = .clear
        // Finally create the fields
        otpField.configure()
        return otpField
    }
    
    ///  Check if it is valid to intermediate editing
    ///  if  intermediate editing is not allowed, then check for last filled field in forward direction.
    /// - Parameter textField: current triggered textField
    /// - Returns: true if he can edit, or not
    private func isPreviousFieldsEntered(forTextField textField: UITextField) -> Bool {
        var isTextFilled = true
        var nextOTPField: UITextField?
        
        if !shouldAllowIntermediateEditing {
            for index in stride(from: 1, to: fieldsCount + 1, by: 1) {
                let tempNextOTPField = viewWithTag(index) as? UITextField
                
                if let tempNextOTPFieldText = tempNextOTPField?.text, tempNextOTPFieldText.isEmpty {
                    nextOTPField = tempNextOTPField
                    break
                }
            }
            
            if let nextOTPField = nextOTPField {
                isTextFilled = (nextOTPField == textField || (textField.tag) == (nextOTPField.tag - 1))
            }
        }
        return isTextFilled
    }
    
    // Helper function to get the OTP String entered
    private func getEnteredOTPString(isDeleted: Bool) {
        if isDeleted {
            // Set the default enteres state for otp entry
            for index in stride(from: 0, to: fieldsCount, by: 1) {
                var otpField = viewWithTag(index + 1) as? OTPTextField
                
                if otpField == nil {
                    otpField = getOTPField(forIndex: index)
                }
            }
            delegate?.otpViewValueDidChanged?(otp: otpCurruntValue())
            delegate?.otpEntered?(otp: nil)
        } else {
            delegate?.otpViewValueDidChanged?(otp: otpCurruntValue())
            guard let enteredOTPString =  otpCurruntValue(), enteredOTPString.count == fieldsCount else { return }
            showFullState()
            delegate?.otpEntered?(otp: enteredOTPString)
            for index in stride(from: 0, to: fieldsCount, by: 1) {
                var otpField = viewWithTag(index + 1) as? OTPTextField
                
                if otpField == nil {
                    otpField = getOTPField(forIndex: index)
                }
            }
        }
    }
    
    /// Iterate in secureEntryData array and return current OTP as String
    /// - Returns: current Otp Value. nil if empty
    private func otpCurruntValue() -> String? {
        var enteredOTPString = ""
        for index in stride(from: 0, to: secureEntryData.count, by: 1) {
            if !secureEntryData[index].isEmpty {
                enteredOTPString.append(secureEntryData[index])
            }
        }
        return enteredOTPString
    }
    
    /// Add Text to the textField, animate text to SecureTextEntry
    /// - Parameters:
    ///   - textField: current TextField
    ///   - text: text that user had entered
    private func updateTextField(field textField: UITextField,with text: String) {
        if secureEntry {
            textField.isSecureTextEntry = false
            textField.text = text
            DispatchQueue.main.asyncAfter(wallDeadline: .now() + 0.4) {
                textField.isSecureTextEntry = true
            }
        } else {
            textField.text = text
        }
    }
    
    /// Update current OTPField + next OTP Field with curserColor, and update  becomeFirstResponder action
    /// - Parameters:
    ///   - textField: current TextField
    ///   - text: text added to field
    /// - Returns: valid to access
    private func updateOTPForward(field textField: UITextField,with text: String) -> Bool {
        let nextOTPField = viewWithTag(textField.tag + 1)
        
        if let nextOTPField = nextOTPField {
            if !text.isEmpty {
                currentTag = textField.tag + 1
                guard let nextOTPField = nextOTPField as? OTPTextField else { return false }
                guard let textField = textField as? OTPTextField else { return false }
                nextOTPField.setCursorColor(withColor: cursorColor)
                textField.setCursorColor(withColor: defaultBorderColor)
            }
            nextOTPField.becomeFirstResponder()
            
        } else if code() != nil {
            textField.resignFirstResponder()
            guard let textField = textField as? OTPTextField else {
                return false
            }
            textField.setCursorColor(withColor: defaultBorderColor)
        }
        // Get the entered string
        getEnteredOTPString(isDeleted: false)
        
        return false
    }
    
    /// In case text deleted from currentOTPField update curserColor,
    /// and update  becomeFirstResponder action
    /// - Parameter textField: currentField
    /// - Returns: valid to access
    private func updateOTPBackward(currentField textField: UITextField) -> Bool {
        let currentText = textField.text ?? ""
        let isValidToAccess: Bool = textField.tag > 1
        guard let textField = textField as? OTPTextField else { return false }
        deleteText(in: textField)
        if !isValidToAccess { return false }
        guard let prevOTPField = viewWithTag(textField.tag - 1) as? OTPTextField else { return false }
        
        if currentText.isEmpty {
            prevOTPField.setCursorColor(withColor: cursorColor)
            textField.setCursorColor(withColor: defaultBorderColor)
        } else {
            textField.setCursorColor(withColor: defaultBorderColor)
        }
        prevOTPField.becomeFirstResponder()
        return false
    }
    
    /// Remove all fields
    private func removeAll() {
        textFields.forEach{$0.text = nil}
    }
}

// MARK: - Selectors
extension OTPView {
    /// textFieldDidTap reset the otpView
    @objc private func textFieldDidTap() {
        textFields.forEach{$0.text = ""}
        currentTag = 1
        textFields[0].becomeFirstResponder()
        for i in 0..<secureEntryData.count {
            secureEntryData[i] = ""
        }
        delegate?.otpEntered?(otp: nil)
    }
}
