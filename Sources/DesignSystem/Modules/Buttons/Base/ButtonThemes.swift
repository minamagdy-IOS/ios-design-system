//
//  ButtonThemes.swift
//
//  Created by Moamen on 01/03/2023.
//

import Foundation

class ButtonPrimaryTheme: ButtonThemeProtocol {
    var theme: ButtonTheme = .primary
    var borderWidth: CGFloat = 0.0
    var cornerRadius: CGFloat = 8
}

class ButtonSecondaryTheme: ButtonThemeProtocol {
    var theme: ButtonTheme = .secondary
    var borderWidth: CGFloat = 0.0
    var cornerRadius: CGFloat = 8
}

class ButtonTertiaryTheme: ButtonThemeProtocol {
    var theme: ButtonTheme = .tertiary
    var borderWidth: CGFloat = 1
    var cornerRadius: CGFloat = 8
}

class ButtonTextTheme: ButtonThemeProtocol {
    var theme: ButtonTheme = .text
    var borderWidth: CGFloat = 0.0
    var cornerRadius: CGFloat = 0
}
