//
//  DatePickerInputFieldView.swift
//
//  Created by Moamen on 06/05/2024.
//

import UIKit
import UtilitiesKit

public class DatePickerInputFieldView: InputFieldView {
    // MARK: - Public Properties
    private var dateFormat: String = "yyyy-MM-dd"

    // MARK: - Public Properties
    public var selectedDate: DateViewModel?
    public var bottomSheetViewHeight: CGFloat = 550
    public var calendarType: DatePickerCalendarTypes = .default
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
    public init(title: String? = nil, attributedTitle: NSAttributedString? = nil, placeholder: String? = nil, hintMessage: String? = nil, dateFormat: String = "yyyy-MM-dd", isRequired: Bool = false) {
        self.dateFormat = dateFormat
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
            rightIconImage: UIImage(named: "date_picker_icon", in: .module, compatibleWith: nil),
            textAlignment: Util.isLanguageArabic ? .right : .left)
        isRightButtonAppear = true
    }

    override func rightImageViewDidTap() {
        super.rightImageViewDidTap()
        switch inputFieldState {
        case .disabled:
            break
        default:
            didShowDatePickerBottomSheet()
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
    
    func didShowDatePickerBottomSheet() {
        guard let controller = UIApplication.topViewController() else { return }
        let pickerController = DatePickerViewController.initModule()
        pickerController.delegate = self
        pickerController.selectedDate = selectedDate
        pickerController.calendarType = calendarType
        let sheetController = BottomSheetViewController(viewController: pickerController)
        sheetController.present(in: controller, size: .fixed(bottomSheetViewHeight))
    }
}

// MARK: - DropDown Delegate
extension DatePickerInputFieldView: DatePickerDelegate {
    public func selectedDate(date: DateViewModel?) {
        guard let date = date else { return }
        selectedDate = date
        delegate?.endEditing(view: self)
    }
}
