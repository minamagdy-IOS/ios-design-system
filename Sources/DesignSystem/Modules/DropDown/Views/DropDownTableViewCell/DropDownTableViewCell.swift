//
//  DropDownTableViewCell.swift
//
//  Created by Moamen on 26/04/2024.
//

import UIKit
import UtilitiesKit

class DropDownTableViewCell: UITableViewCell {
    // MARK: - Private Properties
    private var statusInfo: DropDownItemStatusInterface?
    private let statusFactory = DropDownItemStatusFactory()

    // MARK: - Computed Variables
    private lazy var containerView: UIView = {
        let view = UIView()
        view.clipsToBounds = true
        view.addCornerRadius(8)
        return view
    }()

    private lazy var titleLabel: UILabel = {
        let label = UILabel()
        return label
    }()

    // MARK: - Initialization's
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        backgroundColor = .clear
        selectionStyle = .none
        setupSubViews()
        setupConstraints()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Private Methods
    private func setupSubViews() {
        contentView.addSubview(containerView)
        containerView.addSubview(titleLabel)
    }

    private func setupConstraints() {
        containerView.edgesToSuperView(padding: UIPadding(top: 8, bottom: 8))
        titleLabel.edgesToSuperView(padding: UIPadding(top: 16, left: 16, bottom: 16, right: 16))
    }

    // MARK: - Public Methods
    public func configure(with dataModel: DropDownItemViewModel?) {
        guard let dataModel = dataModel else { return }
        titleLabel.text = dataModel.itemTitle
        switchStatus(status: dataModel.itemStatus)
    }

    public func switchStatus(status: DropDownItemStatus) {
        statusInfo = statusFactory.createItemStatus(for: status)
        containerView.backgroundColor = statusInfo?.backgroundColor
        containerView.addBorderWith(width: 1, color: statusInfo?.borderColor ?? .clear)
        titleLabel.textColor = statusInfo?.titleColor
        titleLabel.font = statusInfo?.titleFont
    }
}
