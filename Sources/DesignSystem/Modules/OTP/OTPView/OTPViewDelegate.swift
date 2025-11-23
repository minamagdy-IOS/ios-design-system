//
//  OTPViewDelegate.swift
//
//  Created by Moamen on 14/02/2023.
//

import Foundation

// MARK: - OTPView delegate methods
@objc public protocol OTPViewDelegate {
    @objc optional func shouldBecomeFirstResponderForOTP(otpTextFieldIndex index: Int) -> Bool
    @objc optional func otpViewValueDidChanged(otp: String?)
    @objc optional func otpEntered(otp: String?)
}
