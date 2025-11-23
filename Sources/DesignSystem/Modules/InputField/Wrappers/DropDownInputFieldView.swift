//
//  DropDownInputFieldView.swift
//
//  Created by Moamen on 05/03/2023.
//

import UIKit
import UtilitiesKit

public class DropDownInputFieldView: InputFieldView {
    // MARK: - Private Properties
    private var dropViewModel: DropDownViewModelProtocol?
    private var selectionType: DropDownSelectionTypes = .single
    
    // MARK: - Public Properties
    public var bottomSheetViewHeight: CGFloat = 400
    public var selectedTap: TabViewModel? {
        didSet {
            delegate?.endEditing(view: self)
        }
    }

    public var selectedItem: DropDownItemViewModel? {
        didSet {
            dropViewModel?.selectedItem = selectedItem
            delegate?.endEditing(view: self)
        }
    }

    public var selectedItems: [DropDownItemViewModel]? {
        didSet {
            dropViewModel?.selectedItems = selectedItems
            delegate?.endEditing(view: self)
        }
    }

    public var isSearchHidden: Bool? {
        didSet {
            dropViewModel?.isSearchHidden = isSearchHidden
        }
    }
    
    public var categories: [TabViewModel]? {
        didSet {
            dropViewModel?.setupCategoryDataSource(items: categories)
        }
    }

    public var dataSource: [DropDownItemViewModel]? {
        didSet {
            dropViewModel?.setupDataSource(items: dataSource)
        }
    }

    public var title: String? {
        didSet {
            inputFieldTitle = title
            dropViewModel?.titleString = title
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
    public init(title: String? = nil, attributedTitle: NSAttributedString? = nil, placeholder: String? = nil, hintMessage: String? = nil, dataSource: [DropDownItemViewModel]? = nil, categories: [TabViewModel]? = nil, selectionType: DropDownSelectionTypes = .single, isSearchHidden: Bool? = nil, isRequired: Bool = false) {
        self.selectionType = selectionType
        super.init()
        inputFieldTitle = title
        inputFieldMessage = hintMessage
        inputFieldIsRequired = isRequired
        inputFieldPlaceholder = placeholder
        inputFieldAttributedTitle = attributedTitle
        textField.isUserInteractionEnabled = false
        dropViewModel = DropDownViewModel(selectionType: selectionType, items: dataSource, categories: categories, delegate: self, isSearchHidden: isSearchHidden, title: title)
        setupAppearance()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: - Private Methods
    private func setupAppearance() {
        let rightIconImage = UIImage(named: (selectionType == .multiple) ? "input_field_add_icon" : "drop_down_arrow_icon", in: .module, compatibleWith: nil)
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
            rightIconImage: rightIconImage,
            textAlignment: Util.isLanguageArabic ? .right : .left)
        isRightButtonAppear = true
    }

    override func rightImageViewDidTap() {
        super.rightImageViewDidTap()
        switch inputFieldState {
        case .disabled:
            break
        default:
            didShowDropDownBottomSheet()
            textField.becomeFirstResponder()
        }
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
        let sheetController = BottomSheetViewController(
            viewController: DropDownViewController.initModule(viewModel: dropViewModel))
        sheetController.present(in: controller, size: .fixed(bottomSheetViewHeight))
    }
}

// MARK: - DropDown Delegate
extension DropDownInputFieldView: DropDownDelegate {
    public func selectedTap(tap: TabViewModel?) {
        selectedTap = tap
    }

    public func selectedItem(item: DropDownItemViewModel?) {
        selectedItem = item
    }

    public func selectedItems(items: [DropDownItemViewModel]?) {
        selectedItems = items
    }
}
