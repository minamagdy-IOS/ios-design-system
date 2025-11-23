//
//  TextAreaView.swift
//
//  Created by Moamen on 05/05/2024.
//

import UtilitiesKit
import UIKit

public class TextAreaView: UIView {
    // MARK: - Private Properties
    private var statusFactory = TextAreaViewStatusFactory()
    private var statusInfo: TextAreaViewStatusProtocol?
 
    // MARK: - Computed Variables
    private lazy var titleLabel: UILabel = {
        let label = UILabel()
        label.backgroundColor = .clear
        return label
    }()

    private lazy var horizontalView: UIView = {
        let view = UIView()
        view.layer.borderWidth = 1
        view.layer.cornerRadius = 8
        return view
    }()

    private lazy var placeHolderLabel: UILabel = {
        let label = UILabel()
        label.backgroundColor = .clear
        label.textColor = .grayEmptyColor3
        label.font = .Body3
        return label
    }()

    private lazy var textView: UITextView = {
        let textView = UITextView()
        textView.delegate = self
        textView.backgroundColor = .clear
        textView.textAlignment = Util.isLanguageArabic ? .right : .left
        return textView
    }()

    private lazy var messageContentStack: UIStackView = {
        let stackView = UIStackView(arrangedSubviews: [messageLabel, messageIcon])
        stackView.spacing = 16
        stackView.alignment = .fill
        stackView.distribution = .fill
        stackView.axis = .horizontal
        stackView.isHidden = true
        return stackView
    }()

    private lazy var messageLabel: UILabel = {
        let label = UILabel()
        label.backgroundColor = .clear
        return label
    }()

    private lazy var messageIcon: UIImageView = {
        let image = UIImageView()
        image.backgroundColor = .clear
        image.contentMode = .scaleAspectFit
        image.set(width: 12, height: 12)
        return image
    }()

    private lazy var verticalStack: UIStackView = {
        let stackView = UIStackView(arrangedSubviews: [
            titleLabel,
            horizontalView,
            messageContentStack
        ])
        stackView.spacing = 8
        stackView.alignment = .fill
        stackView.distribution = .fill
        stackView.axis = .vertical
        return stackView
    }()

    // MARK: - Public Properties
    public weak var delegate: TextAreaViewDelegate?
    public var title: String? {
        didSet {
            updateTitleLabel()
        }
    }

    public var attributedTitle: NSAttributedString? {
        didSet {
            updateTitleLabel()
        }
    }

    public var isRequired: Bool = false {
        didSet {
            updateIsRequiredField()
        }
    }

    public var placeholder: String? {
        didSet {
            placeHolderLabel.text = placeholder
        }
    }

    public var text: String? {
        get {
            return textView.text
        } set {
            textView.text = newValue
            placeHolderLabel.isHidden = !(newValue?.isEmpty ?? true)
            delegate?.textAreaChanged(with: newValue, view: self)
        }
    }

    // MARK: - Initializers
    public init(status: TextAreaViewStatuses = .default) {
        super.init(frame: .zero)
        start()
        buildState(status: status)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Private Methods
    private func start() {
        backgroundColor = .clear
        setupSubViews()
        setupConstraints()
        updateTitleLabel()
        updateIsRequiredField()
    }

    private func setupSubViews() {
        addSubview(verticalStack)
        horizontalView.addSubviews([placeHolderLabel, textView])
    }

    private func setupConstraints() {
        verticalStack.edgesToSuperView()
        placeHolderLabel.edgesToSuperView(
            exclude: .bottom,
            padding: UIPadding(top: 8, left: 16, right: 16))
        textView.edgesToSuperView(padding: UIPadding(left: 8, bottom: 8, right: 8))
    }

    private func buildState(status: TextAreaViewStatuses) {
        statusInfo = statusFactory.createStatus(for: status)
        textView.font = statusInfo?.textViewFont
        textView.textColor = statusInfo?.textViewColor
        textView.tintColor = statusInfo?.textViewTintColor
        textView.isUserInteractionEnabled = statusInfo?.isTextViewEnabled ?? true
        horizontalView.backgroundColor = statusInfo?.backgroundColor
        horizontalView.layer.borderColor = statusInfo?.borderColor.cgColor
        messageLabel.textColor = statusInfo?.tintColor
        messageLabel.font = statusInfo?.messageFont
        messageIcon.tintColor = statusInfo?.tintColor
        configureMessageContentStack(status: status)
    }

    private func updateTitleLabel() {
        titleLabel.attributedText = attributedTitle ?? NSAttributedString(string: title ?? "", attributes: [.font: UIFont.H7, .foregroundColor: UIColor.textTitleColor])
    }

    private func updateIsRequiredField() {
        guard let name = title else { return }
        let description = isRequired ? "\(name) \("*")" : "\(name)"
        let paragraphStyle = NSMutableParagraphStyle()
        paragraphStyle.lineSpacing = 2
        let attributedString = NSMutableAttributedString(
            string: description,
            attributes: [.paragraphStyle: paragraphStyle])
        attributedString.applyAttributedString(
            font: .H7,
            color: .textTitleColor,
            subString: name)
        if isRequired {
            attributedString.applyAttributedString(
                font: .H7,
                color: .errorAlertColor,
                subString: "*")
        }
        attributedTitle = attributedString
        updateTitleLabel()
    }

    private func configureMessageContentStack(status: TextAreaViewStatuses) {
        switch status {
        case .success(let message):
            messageLabel.text = message
            messageIcon.image = UIImage(named: "circle-check", in: .module, compatibleWith: nil)?.withRenderingMode(.alwaysTemplate)
            messageContentStack.isHidden = message == nil
        case .error(let message):
            messageLabel.text = message
            messageIcon.image = UIImage(named: "circle-info", in: .module, compatibleWith: nil)?.withRenderingMode(.alwaysTemplate)
            messageContentStack.isHidden = message == nil
        default:
            messageContentStack.isHidden = true
        }
    }

    // MARK: - Public Methods
    public func changeStatus(to status: TextAreaViewStatuses) {
        buildState(status: status)
    }
}

extension TextAreaView: UITextViewDelegate {
    public func textViewDidBeginEditing(_ textView: UITextView) {
        UIView.animate(withDuration: 0.2) { [weak self] in
            guard let self = self else { return }
            self.changeStatus(to: .writing)
        }
        if textView.text.isEmpty {
            delegate?.beginEditing(view: self)
        }
    }

    public func textViewDidEndEditing(_ textView: UITextView) {
        UIView.animate(withDuration: 0.2) { [weak self] in
            guard let self = self else { return }
            self.changeStatus(to: .default)
        }
        delegate?.endEditing(view: self)
    }

    public func textView(_ textView: UITextView, shouldChangeTextIn range: NSRange, replacementText text: String) -> Bool {
        return true
    }

    public func textViewDidChange(_ textView: UITextView) {
        placeHolderLabel.isHidden = !textView.text.isEmpty
        delegate?.textAreaChanged(with: textView.text, view: self)
    }
}
