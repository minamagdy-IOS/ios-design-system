//
//  MultipleInputsInputFieldView.swift
//  DesignSystem
//
//  Created by Moamen on 13/11/2024.
//

import UIKit
import UtilitiesKit

public class MultipleInputsInputFieldView: UIView {
    // MARK: - Public Properties
    public weak var delegate: MultipleInputsInputFieldViewDelegate?
    public var dataSource: [String] = [] {
        didSet {
            setupInformationView()
            inputField.dataSource = dataSource
        }
    }

    public var title: String? {
        didSet {
            inputField.title = title
        }
    }

    public var attributedTitle: NSAttributedString? {
        didSet {
            inputField.attributedTitle = attributedTitle
        }
    }

    public var text: String? {
        didSet {
            inputField.text = text
        }
    }

    public var placeholder: String? {
        didSet {
            inputField.placeholder = placeholder
        }
    }

    public var hintMessage: String? {
        didSet {
            inputField.inputFieldMessage = hintMessage
        }
    }

    public var isRequired: Bool = false {
        willSet {
            inputField.isRequired = newValue
        }
    }

    // MARK: - Computed Views
    private lazy var inputField: MultipleInputFieldView = {
        let inputFieldView = MultipleInputFieldView()
        inputFieldView.delegate = self
        return inputFieldView
    }()

    private lazy var addedInputsStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .vertical
        stackView.alignment = .fill
        stackView.distribution = .fill
        return stackView
    }()

    // MARK: - Initializers
    public init() {
        super.init(frame: .zero)
        start()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: - Private Methods
    private func start() {
        setupAppearance()
        addSubViews()
        setupConstraints()
    }

    private func setupAppearance() {
        backgroundColor = .clear
    }

    private func addSubViews() {
        addSubviews([inputField, addedInputsStackView])
    }
    
    private func setupConstraints() {
        inputField.anchor(
            top: self.topAnchor,
            bottom: addedInputsStackView.topAnchor,
            leading: self.leadingAnchor,
            trailing: self.trailingAnchor,
            padding: UIPadding(bottom: 8))
        addedInputsStackView.anchor(
            top: inputField.bottomAnchor,
            bottom: self.bottomAnchor,
            leading: self.leadingAnchor,
            trailing: self.trailingAnchor,
            padding: UIPadding(top: 8))
    }

    private func setupInformationView() {
        if !addedInputsStackView.arrangedSubviews.isEmpty {
            for view in addedInputsStackView.arrangedSubviews {
                view.removeFromSuperview()
            }
        }
        guard !dataSource.isEmpty else { return }
        for (index, value) in dataSource.enumerated() {
            let inputView = MultipleInputFieldAddedInputView()
            inputView.tag = index
            inputView.title = value
            inputView.delegate = self
            addedInputsStackView.addArrangedSubview(inputView)
        }
    }

    func didDeleteSelectedItem(item: String?) {
        dataSource.removeAll { $0.lowercased() == item?.lowercased() }
        inputField.dataSource = dataSource
        delegate?.endEditing(view: self)
    }
}

// MARK: - InputField delegate
extension MultipleInputsInputFieldView: InputFieldDelegate {
    public func endEditing(view: InputFieldView) {
        dataSource = inputField.dataSource
        delegate?.endEditing(view: self)
    }
}

extension MultipleInputsInputFieldView: MultipleInputsInputFieldViewDelegate {
    public func didTapDeleteItemAction(item: String?) {
        didDeleteSelectedItem(item: item)
    }
}
