//
//  OTPTextField.swift
//
//  Created by Moamen on 14/02/2023.
//

import UtilitiesKit
import UIKit

class OTPTextField: UITextField {
    
    //MARK: - Internal Properties
    var otpBorderColor: UIColor = .borderColor
    var selectedColor: UIColor = .primaryColor
    var otpBorderHieght: CGFloat = 1
    var otpCornerRadius: CGFloat = 8
    
    //MARK: - Initialization
    init() {
        super.init(frame: .zero)
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }
    
    // For the padding from the left
    override func textRect(forBounds bounds: CGRect) -> CGRect {
        return CGRect(x: bounds.origin.x.center, y: bounds.origin.y.center, width: bounds.width, height: bounds.height)
    }
    
    override func editingRect(forBounds bounds: CGRect) -> CGRect {
        return CGRect(x: bounds.origin.x.center, y: bounds.origin.y.center, width: bounds.width, height: bounds.height)
    }
    
    override func deleteBackward() {
        super.deleteBackward()
        _ = delegate?.textField?(self, shouldChangeCharactersIn: NSMakeRange(0, 0), replacementString: "")
    }
    
}

extension OTPTextField {
    func configure() {
        keyboardType = .asciiCapableNumberPad
        textColor = .textTitleColor
        font = .H2
        text = ""
        isSecureTextEntry = false
        autocorrectionType = .no
        textAlignment = .center
        if #available(iOS 12.0, *) {
            textContentType = .oneTimeCode
        }
        setCursorColor(withColor: otpBorderColor)
    }
    
    func setCursorColor(withColor color: UIColor) {
        rounded(borderWidth: otpBorderHieght, cornerRadius: otpCornerRadius, borderColor: color)
    }
}
