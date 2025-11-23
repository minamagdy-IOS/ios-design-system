//
//  SelectableView.swift
//  DesignSystem
//
//  Created by Moamen on 11/11/2024.
//

import UIKit
import UtilitiesKit

public class SelectableView: UIView {
    // MARK: - Private Properties
    private var statusFactory = SelectableViewStatusFactory()
    private var statusInfo: SelectableViewStatusInterface?
    private var typeFactory = SelectableViewTypeFactory()
    private var typeInfo: SelectableViewTypeInterface?
    
    // MARK: - Computed Variables
    private lazy var containerView: UIView = {
        let view = UIView()
        view.clipsToBounds = true
        view.addTapGesture(target: self, action: #selector(containerViewDidTap))
        return view
    }()

    private lazy var titleLabel: UILabel = {
        let label = UILabel()
        label.numberOfLines = 0
        return label
    }()

    private lazy var imageView: UIImageView = {
        let imgeView = UIImageView()
        imgeView.contentMode = .scaleToFill
        return imgeView
    }()

    // MARK: - Public Properties
    public var delegate: SelectableViewDelegate?
    public var title: String? {
        didSet {
            titleLabel.text = title
        }
    }

    public var attributedTitle: NSAttributedString? {
        didSet {
            titleLabel.attributedText = attributedTitle
        }
    }

    // MARK: - Initializers
    public init(
        title: String? = nil,
        attributedTitle: NSAttributedString? = nil,
        type: SelectableViewType = .checkBox,
        status: SelectableViewStatus = .unSelected
    ) {
        super.init(frame: .zero)
        self.title = title
        self.attributedTitle = attributedTitle
        self.typeInfo = typeFactory.createType(for: type)
        self.statusInfo = statusFactory.createStatus(for: status)
        build()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: - Private Methods
    private func build() {
        backgroundColor = .clear
        setupSubViews()
        setupConstraints()
        buildType()
        buildStatus()
    }

    private func setupSubViews() {
        addSubview(containerView)
        containerView.addSubviews([imageView, titleLabel])
    }

    private func setupConstraints() {
        containerView.edgesToSuperView()
        imageView.anchor(
            top: containerView.topAnchor,
            leading: containerView.leadingAnchor,
            trailing: titleLabel.leadingAnchor,
            padding: UIPadding(top: 4, right: 10),
            width: 20,
            height: 20)
        titleLabel.anchor(
            top: containerView.topAnchor,
            bottom: containerView.bottomAnchor,
            leading: imageView.trailingAnchor,
            trailing: containerView.trailingAnchor,
            padding: UIPadding(top: 4, left: 10, bottom: 4))
    }

    private func buildStatus() {
        titleLabel.text = title
        if let attributedTitle = attributedTitle {
            titleLabel.attributedText = attributedTitle
        } else {
            titleLabel.font = statusInfo?.titleFont
            titleLabel.textColor = statusInfo?.titleColor
        }
        imageView.isHighlighted = (statusInfo?.status == .selected)
        containerView.backgroundColor = statusInfo?.backgroundColor
    }
 
    private func buildType() {
        imageView.image = typeInfo?.unSelectedImage
        imageView.highlightedImage = typeInfo?.selectedImage
    }

    @objc private func containerViewDidTap() {
        if statusInfo?.status == .selected {
            changeStatus(to: .unSelected)
        } else {
            changeStatus(to: .selected)
        }
        imageView.pop()
        delegate?.didTapOnSelectableView(status: statusInfo?.status, view: self)
    }

    // MARK: - Public Methods
    public func changeStatus(to status: SelectableViewStatus) {
        statusInfo = statusFactory.createStatus(for: status)
        buildStatus()
    }

    public func changeType(to type: SelectableViewType) {
        typeInfo = typeFactory.createType(for: type)
        buildType()
    }
}
