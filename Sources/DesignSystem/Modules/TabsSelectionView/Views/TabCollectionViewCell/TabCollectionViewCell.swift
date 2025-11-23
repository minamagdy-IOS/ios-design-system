//
//  TabCollectionViewCell.swift
//  
//
//  Created by Moamen on 15/10/2023.
//

import UIKit
import UtilitiesKit

class TabCollectionViewCell: UICollectionViewCell {
    // MARK: - Private Properties
    private var statusInfo: TabStatusInterface?
    private let statusFactory = TabStatusFactory()

    // MARK: - Computed Variables
    private lazy var containerView: UIView = {
        let view = UIView()
        view.clipsToBounds = true
        return view
    }()

    private lazy var titleLabel: UILabel = {
        let label = UILabel()
        label.textAlignment = .center
        return label
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        build()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Private Methods
    private func build() {
        setupSubViews()
        setupConstraints()
    }

    private func setupSubViews() {
        contentView.addSubview(containerView)
        containerView.addSubview(titleLabel)
    }

    private func setupConstraints() {
        containerView.anchor(
            top: contentView.topAnchor,
            bottom: contentView.bottomAnchor,
            leading: contentView.leadingAnchor,
            trailing: contentView.trailingAnchor)
        titleLabel.edgesToSuperView(padding: UIPadding(left: 8, bottom: 2, right: 8))
    }
    
    // MARK: - Public Methods
    public func switchState(status: TabStatus) {
        statusInfo = statusFactory.createTabStatus(for: status)
        containerView.backgroundColor = statusInfo?.backgroundColor
        containerView.rounded(
            borderWidth: 1,
            cornerRadius: statusInfo?.cornerRadius ?? 0,
            borderColor: statusInfo?.borderColor ?? .clear)
        titleLabel.textColor = statusInfo?.titleColor
        titleLabel.font = statusInfo?.titleFont
    }
    
    public func configure(with dataModel: TabViewModel?) {
        guard let dataModel = dataModel else { return }
        titleLabel.text = dataModel.tapTitle
        switchState(status: dataModel.tapStatus)
    }
}
