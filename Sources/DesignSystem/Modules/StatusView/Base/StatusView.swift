//
//  StatusView.swift
//
//  Created by Moamen on 04/02/2024.
//

import UIKit
import UtilitiesKit

public class StatusView: UIView {
    // MARK: - Private Properties
    private var sizeFactory = StatusViewSizeFactory()
    private var statusFactory = StatusViewStatusFactory()
    private var sizeInfo: StatusViewSizeProtocol?
    private var statusInfo: StatusViewStatusProtocol?

    // MARK: - Computed Variables
    private lazy var containerView: UIView = {
        let view = UIView()
        view.clipsToBounds = true
        return view
    }()

    private lazy var titleLabel: UILabel = {
        let label = UILabel()
        label.textAlignment = .center
        label.numberOfLines = 1
        return label
    }()

    // MARK: - Public Properties
    public var title: String? {
        didSet {
            titleLabel.text = title
            buildSize()
        }
    }

    //MARK: - Initialization
    public init(status: StatusViewStatus = .closed, size: StatusViewSize = .large) {
        super.init(frame: .zero)
        sizeInfo = sizeFactory.createSize(for: size)
        statusInfo = statusFactory.createStatus(for: status)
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
        buildSize()
        buildState()
        setupSubViews()
        setupConstraints()
    }

    private func setupSubViews() {
        addSubview(containerView)
        containerView.addSubview(titleLabel)
    }

    private func setupConstraints() {
        containerView.anchor(
            top: self.topAnchor,
            bottom: self.bottomAnchor,
            leading: self.leadingAnchor,
            trailing: self.trailingAnchor)
        titleLabel.edgesToSuperView(padding: UIPadding(top: 4, left: 4, bottom: 4, right: 4))
    }
    
    private func buildState() {
        containerView.backgroundColor = statusInfo?.backgroundColor
        containerView.layer.borderColor = statusInfo?.borderColor.cgColor
        titleLabel.textColor = statusInfo?.titleColor
    }

    private func buildSize() {
        layer.cornerRadius = sizeInfo?.cornerRadius ?? 0.0
        heightAnchor.constraint(equalToConstant: sizeInfo?.height ?? 0.0).isActive = true
        titleLabel.font = sizeInfo?.font
        let labelSize = titleLabel.intrinsicContentSize
        let width = labelSize.width + 20
        constrainWidth(constant: width)
    }

    // MARK: - Public Methods
    public func changeStatus(to status: StatusViewStatus) {
        statusInfo = statusFactory.createStatus(for: status)
        buildState()
    }
    
    public func changeSize(to size: StatusViewSize) {
        sizeInfo = sizeFactory.createSize(for: size)
        buildSize()
    }
}
