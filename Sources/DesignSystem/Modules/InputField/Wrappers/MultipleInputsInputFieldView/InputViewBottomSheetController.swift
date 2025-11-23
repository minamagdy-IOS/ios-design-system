//
//  InputViewBottomSheetController.swift
//  DesignSystem
//
//  Created by Moamen on 14/11/2024.
//

import UIKit
import UtilitiesKit

protocol InputViewBottomSheetControllerDelegate: AnyObject {
    func didEndEditing(with text: String?)
}

class InputViewBottomSheetController: UIViewController {
    // MARK: - Properties
    public weak var delegate: InputViewBottomSheetControllerDelegate?
    public var fieldTitle: String? {
        didSet {
            textAreaView.title = fieldTitle
        }
    }

    public var placeholder: String? {
        didSet {
            textAreaView.placeholder = placeholder
        }
    }

    public var actionButtonTitle: String? {
        didSet {
            actionButton.setTitle(actionButtonTitle, for: .normal)
        }
    }

    // MARK: - Computed Variables
    private lazy var textAreaView: TextAreaView = {
        let textArea = TextAreaView(status: .default)
        textArea.delegate = self
        return textArea
    }()

    private lazy var bottomContainerView: UIView = {
        let view = UIView(frame: .zero)
        view.backgroundColor = .whiteColor
        return view
    }()

    private lazy var actionButton: Button = {
        let button = Button(theme: .primary, size: .medium, status: .disabled)
        button.addTarget(self, action: #selector(actionButtonDidTap), for: .touchUpInside)
        return button
    }()
}

// MARK: - View controller lifecycle methods
extension InputViewBottomSheetController {
    override public func viewDidLoad() {
        super.viewDidLoad()
        setupAppearance()
        setupSubViews()
        setupConstraints()
    }
}

// MARK: - Private Methods
extension InputViewBottomSheetController {
    private func setupAppearance() {
        view.backgroundColor = .whiteColor
    }

    private func setupSubViews() {
        view.addSubviews([
            textAreaView,
            bottomContainerView
        ])
        bottomContainerView.addSubviews([actionButton])
    }

    private func setupConstraints() {
        textAreaView.anchor(
            top: view.topAnchor,
            bottom: bottomContainerView.topAnchor,
            leading: bottomContainerView.leadingAnchor,
            trailing: bottomContainerView.trailingAnchor,
            padding: UIPadding(top: 16, left: 16, bottom: 16, right: 16))
        bottomContainerView.anchor(
            top: textAreaView.bottomAnchor,
            bottom: view.bottomAnchor,
            leading: view.leadingAnchor,
            trailing: view.trailingAnchor)
        actionButton.edgesToSuperView(padding: UIPadding(top: 16, left: 16, bottom: 32, right: 16))
    }

    @objc private func actionButtonDidTap() {
        delegate?.didEndEditing(with: textAreaView.text?.trimmed())
        dismiss(animated: true)
    }
}

extension InputViewBottomSheetController: TextAreaViewDelegate {
    public func beginEditing(view: TextAreaView) {
        textAreaView.changeStatus(to: .writing)
    }

    public func textAreaChanged(with text: String?, view: TextAreaView) {
        guard let text = text?.trimmed(), !text.isEmpty else {
            actionButton.changeStatus(to: .disabled)
            return }
        actionButton.changeStatus(to: .enabled)
    }

    public func endEditing(view: TextAreaView) {
        textAreaView.changeStatus(to: .default)
    }
}
