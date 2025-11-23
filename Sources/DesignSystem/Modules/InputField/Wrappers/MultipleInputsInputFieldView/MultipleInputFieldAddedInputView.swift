//
//  MultipleInputFieldAddedInputView.swift
//  DesignSystem
//
//  Created by Moamen on 14/11/2024.
//

import UIKit
import UtilitiesKit

class MultipleInputFieldAddedInputView: UIView {
    // MARK: - Computed Variables
    private lazy var containerView: UIView = {
        let view = UIView()
        view.clipsToBounds = true
        view.backgroundColor = .whiteColor
        view.rounded(borderWidth: 1, cornerRadius: 8, borderColor: .secondaryLightColor)
        return view
    }()

    private lazy var titleLabel: UILabel = {
        let label = UILabel()
        label.font = .Body3
        label.numberOfLines = 0
        label.textColor = .textTitleColor
        return label
    }()

    private lazy var deleteImageViewIcon: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        imageView.isUserInteractionEnabled = true
        imageView.addTapGesture(target: self, action: #selector(didTapDeleteAction))
        imageView.image = UIImage(named: "input_field_delete_icon", in: .module, compatibleWith: nil)
        return imageView
    }()

    // MARK: - Public Properties
    public weak var delegate: MultipleInputsInputFieldViewDelegate?
    public var title: String? {
        didSet {
            titleLabel.text = title
        }
    }

    //MARK: - Initialization
    public init() {
        super.init(frame: .zero)
        build()
    }

    override init(frame: CGRect) {
        super.init(frame: frame)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Private Methods
    private func build() {
        backgroundColor = .clear
        setupSubViews()
        setupConstraints()
    }

    private func setupSubViews() {
        self.addSubview(containerView)
        containerView.addSubviews([titleLabel, deleteImageViewIcon])
    }

    private func setupConstraints() {
        containerView.edgesToSuperView(padding: UIPadding(bottom: 8))
        titleLabel.anchor(
            top: containerView.topAnchor,
            bottom: containerView.bottomAnchor,
            leading: containerView.leadingAnchor,
            trailing: deleteImageViewIcon.leadingAnchor,
            padding: UIPadding(top: 16, left: 16, bottom: 16, right: 16))
        deleteImageViewIcon.anchor(
            trailing: containerView.trailingAnchor,
            padding: UIPadding(right: 16),
            width: 24,
            height: 24)
        deleteImageViewIcon.centerVertically()
    }

    @objc private func didTapDeleteAction() {
        delegate?.didTapDeleteItemAction(item: title)
    }
}
