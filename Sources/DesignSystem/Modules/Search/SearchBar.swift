//
//  SearchBar.swift
//
//  Created by Moamen on 14/02/2023.
//

import UIKit
import UtilitiesKit

public class SearchBar: UISearchBar {
    
    //MARK: Private Properties
    private var radius:  CGFloat = 8.0
    private var textFieldHeight: CGFloat = 44
    
    // MARK: - Initialization
    public init(textFieldHeight: CGFloat = 44, radius: CGFloat = 8.0) {
        super.init(frame: .zero)
        self.radius = radius
        self.textFieldHeight = textFieldHeight
        setupSearchBarAppearance()
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupSearchBarAppearance()
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        setupSearchBarAppearance()
    }
    
    // MARK: - Private Methods
    private func setupSearchBarAppearance() {
        setupSearchBarImages()
        setupTextField()
        setTextFieldHeight()
    }
    
    private func setupSearchBarImages() {
        searchBarStyle = .minimal
        textField?.addBorderWith(width: 1, color: .borderColor)
        let image = UIImage(named: "search_icon", in: .module, compatibleWith: nil)?.flipImageToEnglish()
        setImage(image, for: .search, state: .normal)
        setImage(UIImage(named: "clearSearch_icon", in: .module, compatibleWith: nil), for: .clear, state: .normal)
    }
    
    private func setupTextField(){
        if #available(iOS 13.0, *) {
            searchTextField.font = .H7
            searchTextField.backgroundColor = .whiteColor
            searchTextField.textColor = .primaryColor
            searchTextField.tintColor = .primaryColor
            searchTextField.layer.cornerRadius = radius
            searchTextField.layer.masksToBounds = true
            searchTextField.textAlignment = Util.isLanguageArabic ? .right : .left
            setPlaceholderText()
        } else {
            textField?.font = .H7
            textField?.backgroundColor = .whiteColor
            textField?.textColor = .primaryColor
            textField?.tintColor = .primaryColor
            textField?.layer.cornerRadius = radius
            textField?.layer.masksToBounds = true
            textField?.textAlignment = Util.isLanguageArabic ? .right : .left
            setPlaceholderText()
        }
    }
    
    private func setTextFieldHeight() {
        let image = UIImage.createColorImage(color: .whiteColor, size: CGSize(width: 1, height: textFieldHeight))
        setSearchFieldBackgroundImage(image, for: .normal)
    }
    
    // MARK: - Public Methods
    /**
     * Call when you need to change textField placeholder text
     * - parameter placeholer: The search textField placeholer
     */
    public func setPlaceholderText(placeholer: String = "searchBar_placeholer_key".localized) {
        if #available(iOS 13.0, *) {
            searchTextField.attributedPlaceholder =  NSAttributedString.init(string: placeholer, attributes: [NSAttributedString.Key.foregroundColor: UIColor.grayEmptyColor3, NSAttributedString.Key.font: UIFont.Body3])
        } else {
            textField?.attributedPlaceholder =  NSAttributedString.init(string: placeholer, attributes: [NSAttributedString.Key.foregroundColor: UIColor.grayEmptyColor3, NSAttributedString.Key.font: UIFont.Body3])
        }
    }
    
}
