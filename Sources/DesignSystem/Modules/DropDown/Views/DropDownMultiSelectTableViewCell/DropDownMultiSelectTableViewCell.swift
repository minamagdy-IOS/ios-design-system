//
//  DropDownMultiSelectTableViewCell.swift
//
//  Created by Moamen on 10/06/2024.
//

import Foundation
import UIKit
import UtilitiesKit

class DropDownMultiSelectTableViewCell: UITableViewCell {
    // MARK: - Computed Variables
    private lazy var containerView: UIView = {
        let view = UIView()
        view.clipsToBounds = true
        view.backgroundColor = .whiteColor
        view.rounded(borderWidth: 1, cornerRadius: 8, borderColor: .borderColor)
        return view
    }()

    private lazy var titleLabel: UILabel = {
        let label = UILabel()
        label.font = .H7
        label.numberOfLines = 0
        label.textColor = .textTitleColor
        return label
    }()

    private lazy var imageViewIcon: UIImageView = {
        let imgeView = UIImageView()
        imgeView.contentMode = .scaleToFill
        imgeView.image = UIImage(named: "drop_down_unChecked_icon", in: .module, compatibleWith: nil)
        imgeView.highlightedImage = UIImage(named: "drop_down_checked_icon", in: .module, compatibleWith: nil)
        return imgeView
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
        containerView.addSubviews([titleLabel, imageViewIcon])
    }

    private func setupConstraints() {
        containerView.edgesToSuperView(padding: UIPadding(top: 8, bottom: 8))
        titleLabel.anchor(
            top: containerView.topAnchor,
            bottom: containerView.bottomAnchor,
            leading: containerView.leadingAnchor,
            trailing: imageViewIcon.leadingAnchor,
            padding: UIPadding(top: 12, left: 16, bottom: 12, right: 16))
        imageViewIcon.anchor(
            leading: titleLabel.trailingAnchor,
            trailing: containerView.trailingAnchor,
            padding: UIPadding(left: 16, right: 16),
            width: 24,
            height: 24)
        imageViewIcon.centerVertically()
    }

    // MARK: - Public Methods
    public func configure(with dataModel: DropDownItemViewModel?) {
        guard let dataModel = dataModel else { return }
        titleLabel.text = dataModel.itemTitle
        switchStatus(status: dataModel.itemStatus)
    }

    public func switchStatus(status: DropDownItemStatus) {
        imageViewIcon.isHighlighted = (status == .selected)
    }
}
