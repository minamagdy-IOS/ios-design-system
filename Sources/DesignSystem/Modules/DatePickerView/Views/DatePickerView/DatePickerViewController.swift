//
//  DatePickerViewController.swift
//  
//  Created by Moamen on 06/05/2024.
//

import UIKit
import UtilitiesKit

public class DatePickerViewController: UIViewController {
    // MARK: - init Module
    static func initModule() -> DatePickerViewController {
        let view = DatePickerViewController(nibName: nil, bundle: nil)
        return view
    }

    // MARK: - Properties
    public weak var delegate: DatePickerDelegate?
    public var calendarType: DatePickerCalendarTypes = .default
    public var selectedDate: DateViewModel? {
        didSet {
            setupDatePicker(with: selectedDate)
        }
    }

    // MARK: - Computed Variables
    private lazy var closeImageView: UIImageView = {
        let image = UIImageView()
        image.backgroundColor = .clear
        image.contentMode = .scaleAspectFill
        image.isUserInteractionEnabled = true
        image.addTapGesture(target: self, action: #selector(closeImageViewDidTap))
        image.image = UIImage(named: "date_picker_close_icon", in: .module, compatibleWith: nil)
        return image
    }()

    private lazy var dateFormatterButtonStack: UIStackView = {
        let stackView = UIStackView(arrangedSubviews: [gregorianButton, hijriButton])
        stackView.alignment = .fill
        stackView.axis = .horizontal
        stackView.distribution = .fillEqually
        return stackView
    }()

    private lazy var gregorianButton: Button = {
        let button = Button(theme: .secondary, size: .small, status: .enabled)
        button.isHidden = true
        button.addTarget(self, action: #selector(gregorianButtonDidTap), for: .touchUpInside)
        button.setTitle("date_picker_gregorian_title_key".localized, for: .normal)
        return button
    }()
    
    private lazy var hijriButton: Button = {
        let button = Button(theme: .secondary, size: .small, status: .unSelected)
        button.isHidden = true
        button.addTarget(self, action: #selector(hijriButtonDidTap), for: .touchUpInside)
        button.setTitle("date_picker_hijri_title_key".localized, for: .normal)
        return button
    }()

    private lazy var datePicker: UIDatePicker = {
        let picker = UIDatePicker()
        picker.datePickerMode = .date
        picker.tintColor = .secondaryColor
        picker.backgroundColor = .whiteColor
        picker.overrideUserInterfaceStyle = .light
        picker.addTarget(self, action: #selector(datePickerValueChanged), for: .valueChanged)
        return picker
    }()

    private lazy var separatorView: UIView = {
        let view = UIView()
        view.backgroundColor = .borderColor
        return view
    }()

    private lazy var confirmButton: Button = {
        let button = Button(theme: .secondary, size: .medium, status: .enabled)
        button.addTarget(self, action: #selector(confirmButtonDidTap), for: .touchUpInside)
        button.setTitle("date_picker_confirm_title_key".localized, for: .normal)
        return button
    }()
}

// MARK: - View controller lifecycle methods
extension DatePickerViewController {
    public override func viewDidLoad() {
        super.viewDidLoad()
        setupAppearance()
        setupSubViews()
        setupConstraints()
        setupCalendarType()
        selectedDate = DateViewModel(date: datePicker.date, calendar: datePicker.calendar)
    }
}

// MARK: - Private Methods
extension DatePickerViewController {
    private func setupDatePicker(with model: DateViewModel?) {
        guard let model = model, let date = model.date, let calendar = model.calendar  else {
            return
        }
        datePicker.date = date
        datePicker.calendar = calendar
        didChangeDatePickerCalendar(identifier: calendar.identifier)
    }

    private func setupAppearance() {
        view.backgroundColor = .whiteColor
        if #available(iOS 14, *) {
            datePicker.preferredDatePickerStyle = .inline
        }
    }

    private func setupSubViews() {
        view.addSubviews([
            closeImageView,
            dateFormatterButtonStack,
            datePicker,
            separatorView,
            confirmButton
        ])
    }

    private func setupConstraints() {
        closeImageView.anchor(
            top: view.topAnchor,
            bottom: dateFormatterButtonStack.topAnchor,
            leading: view.leadingAnchor,
            padding: UIPadding(top: -16, left: 16, bottom: 16),
            width: 16,
            height: 16)
        dateFormatterButtonStack.anchor(
            top: closeImageView.bottomAnchor,
            bottom: datePicker.topAnchor,
            leading: view.leadingAnchor,
            trailing: view.trailingAnchor,
            padding: UIPadding(top: 16, left: 16, right: 16))
        datePicker.anchor(
            top: dateFormatterButtonStack.bottomAnchor,
            bottom: separatorView.topAnchor,
            leading: view.leadingAnchor,
            trailing: view.trailingAnchor,
            padding: UIPadding(left: 16, bottom: 16, right: 16))
        separatorView.anchor(
            top: datePicker.bottomAnchor,
            bottom: confirmButton.topAnchor,
            leading: view.leadingAnchor,
            trailing: view.trailingAnchor,
            padding: UIPadding(bottom: 28),
            height: 1)
        confirmButton.edgesToSuperView(
            exclude: .top,
            padding: UIPadding(left: 16, right: 16),
            safeArea: true)
    }

    private func setupCalendarType() {
        switch calendarType {
        case .gregorian:
            hijriButton.isHidden = true
            gregorianButton.isHidden = false
            gregorianButton.changeStatus(to: .enabled)
            didChangeDatePickerCalendar(identifier: .gregorian)
        case .islamicUmmAlQura:
            hijriButton.isHidden = false
            gregorianButton.isHidden = true
            hijriButton.changeStatus(to: .enabled)
            didChangeDatePickerCalendar(identifier: .islamicUmmAlQura)
        default:
            hijriButton.isHidden = false
            gregorianButton.isHidden = false
            gregorianButton.changeStatus(to: .enabled)
            hijriButton.changeStatus(to: .unSelected)
            didChangeDatePickerCalendar(identifier: .gregorian)
        }
    }

    private func didChangeDatePickerCalendar(identifier: Calendar.Identifier) {
        datePicker.calendar = Calendar(identifier: identifier)
    }
}

// MARK: - Selectors
extension DatePickerViewController {
    @objc private func closeImageViewDidTap() {
        dismiss(animated: true)
    }

    @objc private func gregorianButtonDidTap() {
        hijriButton.changeStatus(to: .unSelected)
        gregorianButton.changeStatus(to: .enabled)
        didChangeDatePickerCalendar(identifier: .gregorian)
    }

    @objc private func hijriButtonDidTap() {
        gregorianButton.changeStatus(to: .unSelected)
        hijriButton.changeStatus(to: .enabled)
        didChangeDatePickerCalendar(identifier: .islamicUmmAlQura)
    }

    @objc private func datePickerValueChanged() {
        selectedDate = DateViewModel(date: datePicker.date, calendar: datePicker.calendar)
    }

    @objc private func confirmButtonDidTap() {
        dismiss(animated: true) { [ weak self ] in
            self?.delegate?.selectedDate(date: self?.selectedDate)
        }
    }
}

