//
//  InputFieldView.swift
//
//  Created by Moamen on 05/03/2023.
//

import UtilitiesKit
import UIKit

public class InputFieldView: UIView, UITextFieldDelegate, InputTextFieldDelegate {
    // MARK: - public Properties
    public weak var delegate: InputFieldDelegate?
    public var text: String? {
        get {
            return textField.text
        } set {
            guard let newValue = newValue, !newValue.isEmpty else {
                isRightButtonAppear = false
                return
            }
            delegate?.textFieldChanged(with: newValue, view: self)
            if newValue == nil { return }
            if !isRightButtonAppear && inputFieldState != .disabled { isRightButtonAppear = true }
            textField.text = newValue
        }
    }
    
    // MARK: - Internal Properties
    var inputFieldState: InputFieldStateType?
    var inputText: String?
    var inputFieldBorderColorWhileWriting: UIColor?
    var viewModel: InputFieldViewModel? {
        willSet {
            guard let viewModel = newValue else { return }
            inputFieldFont = viewModel.inputFieldFont
            inputFieldTextColor = viewModel.inputFieldTextColor
            inputFieldMessageFont = viewModel.inputFieldMessageFont
            inputFieldBorderColor = viewModel.borderColor
            inputFieldBorderColorWhileWriting = viewModel.borderColorWhileWriting
            rightIcon = viewModel.rightIconImage
            textAlignment = viewModel.textAlignment
        }
    }
    
    var inputFieldTitle: String? {
        didSet {
            updateTitleLabel()
        }
    }

    var inputFieldAttributedTitle: NSAttributedString? {
        didSet {
            updateTitleLabel()
        }
    }

    var inputFieldPlaceholder: String? {
        didSet {
            textField.attributedPlaceholder = NSAttributedString(string: inputFieldPlaceholder ?? "", attributes: [NSAttributedString.Key.foregroundColor: UIColor.grayEmptyColor3, .font: UIFont.Body3])
        }
    }
    
    var rightIcon: UIImage? {
        didSet {
            setRightImageView()
        }
    }

    public var inputFieldIsRequired: Bool = false {
        didSet {
            updateIsRequiredField()
        }
    }

    var inputFieldMessage: String? {
        didSet {
            configureMessageLabel(message: inputFieldMessage)
        }
    }
    
    var isRightButtonAppear = false {
        willSet {
            rightImageView.isHidden = !newValue
        }
    }
    
    // MARK: - Private Properties
    private var inputFieldFont: UIFont? {
        didSet {
            textField.font = inputFieldFont
        }
    }
    
    private var inputFieldTextColor: UIColor? {
        didSet {
            textField.textColor = inputFieldTextColor
        }
    }
    
    private var textAlignment: NSTextAlignment? {
        didSet {
            if let textAlignment = textAlignment {
                titleLabel.textAlignment = textAlignment
                textField.textAlignment = textAlignment
                messageLabel.textAlignment = textAlignment
            }
        }
    }
    
    private var inputFieldBorderColor: UIColor? {
        didSet {
            if let inputFieldBorderColor = inputFieldBorderColor {
                horizontalView.layer.borderColor = inputFieldBorderColor.cgColor
            }
        }
    }
    
    private var inputFieldMessageColor: UIColor? {
        didSet {
            messageLabel.textColor = inputFieldMessageColor
            messageIcon.tintColor = inputFieldMessageColor
        }
    }
    
    private var inputFieldMessageFont: UIFont? {
        didSet {
            messageLabel.font = inputFieldMessageFont
        }
    }
    
    // MARK: - Computed Variables
    private lazy var titleLabel: UILabel = {
        let label = UILabel()
        label.backgroundColor = .clear
        label.setHeight(20)
        return label
    }()
    
    private lazy var horizontalView: UIView = {
        let view = UIView()
        view.backgroundColor = .whiteColor
        view.isUserInteractionEnabled = true
        view.layer.borderWidth = 1
        view.layer.cornerRadius = 8
        view.addTapGesture(target: self, action: #selector(rightImageViewDidTap))
        view.setHeight(50)
        return view
    }()
    
    private lazy var horizontalStackView: UIStackView = {
        let stackView = UIStackView(arrangedSubviews: [
            textField,
            rightImageView
        ])
        stackView.spacing = 0
        stackView.alignment = .fill
        stackView.distribution = .fillProportionally
        stackView.axis = .horizontal
        return stackView
    }()
    
    lazy var textField: InputTextField = {
        let textInput = InputTextField()
        textInput.delegate = self
        textInput.inputTextFieldDelegate = self
        textInput.tintColor = .primaryColor
        textInput.backgroundColor = .clear
        return textInput
    }()
    
    private lazy var rightImageView: UIView = {
        let view = UIView()
        view.backgroundColor = .clear
        view.isUserInteractionEnabled = true
        view.setWidth(32)
        return view
    }()
    
    private lazy var rightImageIcon: UIImageView = {
        let image = UIImageView()
        image.backgroundColor = .clear
        image.contentMode = .scaleToFill
        return image
    }()
    
    private lazy var messageContentStack: UIStackView = {
        let stackView = UIStackView(arrangedSubviews: [messageLabel, messageIcon])
        stackView.spacing = 16
        stackView.alignment = .fill
        stackView.distribution = .fill
        stackView.axis = .horizontal
        stackView.isHidden = true
        stackView.setHeight(20)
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
        image.contentMode = .scaleToFill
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
    
    // MARK: - Initializers
    public init() {
        super.init(frame: .zero)
        setupSubViews()
        setupConstraints()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: - Private Methods
    private func setupSubViews() {
        addSubview(verticalStack)
        horizontalView.addSubview(horizontalStackView)
        rightImageView.addSubview(rightImageIcon)
    }
    
    private func setupConstraints() {
        verticalStack.edgesToSuperView()
        horizontalStackView.edgesToSuperView()
        rightImageIcon.centerHorizontally()
        rightImageIcon.centerVertically()
    }

    private func updateTitleLabel() {
        switch inputFieldState {
        case .disabled:
            titleLabel.attributedText = NSAttributedString(
                string: inputFieldTitle ?? "",
                attributes: [
                    .font: UIFont.H7,
                    .foregroundColor: viewModel?.inputFieldDisabledTextColor ?? .textTitleColor])
        default:
            titleLabel.attributedText = inputFieldAttributedTitle ?? NSAttributedString(
                string: inputFieldTitle ?? "",
                attributes: [
                    .font: UIFont.H7,
                    .foregroundColor: UIColor.textTitleColor])
        }
    }

    private func updateIsRequiredField() {
        guard let name = inputFieldTitle else { return }
        let description = inputFieldIsRequired ? "\(name) \("*")" : "\(name)"
        let paragraphStyle = NSMutableParagraphStyle()
        paragraphStyle.lineSpacing = 2
        let attributedString = NSMutableAttributedString(
            string: description,
            attributes: [.paragraphStyle: paragraphStyle])
        attributedString.applyAttributedString(
            font: .H7,
            color: .textTitleColor,
            subString: name)
        if inputFieldIsRequired {
            attributedString.applyAttributedString(
                font: .H7,
                color: .errorAlertColor,
                subString: "*")
        }
        inputFieldAttributedTitle = attributedString
        updateTitleLabel()
    }

    private func setRightImageView() {
        if let icon = rightIcon {
            rightImageIcon.image = icon
            rightImageView.isHidden = false
            rightImageView.isUserInteractionEnabled = true
            rightImageView.addTapGesture(target: self, action: #selector(rightImageViewDidTap))
        } else {
            rightImageView.isHidden = true
            rightImageView.isUserInteractionEnabled = false
        }
        rightImageView.isHidden = !isRightButtonAppear
    }
    
    private func setDefaultState() {
        guard let viewModel = viewModel else { return }
        horizontalView.layer.borderColor = viewModel.borderColor?.cgColor
        inputFieldTextColor = viewModel.inputFieldTextColor
        textField.isEnabled = true
        isRightButtonAppear = true
        configureMessageLabel()
    }
    
    private func setDisableState() {
        guard let viewModel = viewModel else { return }
        horizontalView.layer.borderColor = viewModel.borderDisabledColor?.cgColor
        inputFieldTextColor = viewModel.inputFieldDisabledTextColor
        textField.isEnabled = false
        isRightButtonAppear = false
        configureMessageLabel()
    }
    
    private func setErrorState(errorMessage: String?) {
        guard let viewModel = viewModel else { return }
        inputFieldMessageColor = viewModel.inputFieldErrorTintColor
        horizontalView.layer.borderColor = viewModel.inputFieldErrorTintColor?.cgColor
        inputFieldTextColor = viewModel.inputFieldTextColor
        messageIcon.image = UIImage(named: "circle-info", in: .module, compatibleWith: nil)?.withRenderingMode(.alwaysTemplate)
        isRightButtonAppear = true
        configureMessageLabel(message: errorMessage)
    }
    
    private func setSuccessState(successMessage: String?) {
        guard let viewModel = viewModel else { return }
        inputFieldMessageColor = viewModel.inputFieldSuccessTintColor
        horizontalView.layer.borderColor = viewModel.inputFieldSuccessTintColor?.cgColor
        inputFieldTextColor = viewModel.inputFieldTextColor
        messageIcon.image = UIImage(named: "circle-check", in: .module, compatibleWith: nil)?.withRenderingMode(.alwaysTemplate)
        isRightButtonAppear = true
        configureMessageLabel(message: successMessage)
    }
    
    private func configureMessageLabel(message: String? = nil) {
        if let message = message {
            messageContentStack.isHidden = false
            messageLabel.text = message
        } else {
            messageContentStack.isHidden = true
        }
    }
    
    // MARK: - Internal Method's
    @objc func rightImageViewDidTap() {
        textFieldChanged(with: nil)
    }
    
    // MARK: - InputTextFieldDelegate Method's
    func beginEditing() {
        rightImageView.isHidden = false
        UIView.animate(withDuration: 0.2) { [weak self] in
            guard let self = self else { return }
            self.horizontalView.layer.borderColor = self.inputFieldBorderColorWhileWriting?.cgColor ?? UIColor.primaryColor.cgColor
        }
        if (inputText?.count ?? 0) > 0 { return }
        delegate?.beginEditing(view: self)
    }
    
    func didEndEditing() {
        rightImageView.isHidden = true
        UIView.animate(withDuration: 0.2) { [weak self] in
            guard let self = self else { return }
            self.horizontalView.layer.borderColor = self.viewModel?.borderColor?.cgColor ?? UIColor.secondaryLightColor.cgColor
        }
        delegate?.endEditing(view: self)
    }
    
    func textFieldChanged(with text: String?) {
        delegate?.textFieldChanged(with: text, view: self)
        if text ?? "" != "" && isRightButtonAppear == false {
            isRightButtonAppear = true
        } else if text ?? "" == "" && isRightButtonAppear == true {
            isRightButtonAppear = false
        }
    }

    // MARK: - Public Methods
    public func changeState(to state: InputFieldStateType) {
        inputFieldState = state
        updateTitleLabel()
        switch state {
        case .default:
            setDefaultState()
        case .disabled:
            setDisableState()
        case .error(message: let errorMessage):
            setErrorState(errorMessage: errorMessage)
        case .success(message: let message):
            setSuccessState(successMessage: message)
        }
    }
    
    public func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        return true
    }
}
