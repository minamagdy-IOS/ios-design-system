//
//  DropDownMultiSelectCollectionViewCell.swift
//
//  Created by Moamen on 11/07/2024.
//

import Foundation
import UIKit
import UtilitiesKit

class DropDownMultiSelectCollectionViewCell: UICollectionViewCell {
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
        let imgeView = UIImageView()
        imgeView.contentMode = .scaleToFill
        imgeView.isUserInteractionEnabled = true
        imgeView.addTapGesture(target: self, action: #selector(didTapDeleteAction))
        imgeView.image = UIImage(named: "input_field_delete_icon", in: .module, compatibleWith: nil)
        return imgeView
    }()

    // MARK: - Properties
    public weak var delegate: DropDownMultiSelectProtocol?
    public var dataSource: DropDownItemViewModel? {
        didSet {
            prepareData(with: dataSource)
        }
    }
    
    // MARK: - Initialization's
    override init(frame: CGRect) {
        super.init(frame: frame)
        commonInit()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        commonInit()
    }

    // MARK: - Private Methods
    private func commonInit() {
        setupAppearance()
        setupSubViews()
        setupConstraints()
    }

    private func setupAppearance() {
        backgroundColor = .whiteColor
    }

    private func setupSubViews() {
        contentView.addSubview(containerView)
        containerView.addSubviews([titleLabel, deleteImageViewIcon])
    }

    private func setupConstraints() {
        containerView.edgesToSuperView()
        titleLabel.anchor(
            top: containerView.topAnchor,
            bottom: containerView.bottomAnchor,
            leading: containerView.leadingAnchor,
            trailing: deleteImageViewIcon.leadingAnchor,
            padding: UIPadding(top: 8, left: 8, bottom: 8, right: 8))
        deleteImageViewIcon.anchor(
            leading: titleLabel.trailingAnchor,
            trailing: containerView.trailingAnchor,
            padding: UIPadding(left: 8, right: 8),
            width: 24,
            height: 24)
        deleteImageViewIcon.centerVertically()
    }

    @objc private func didTapDeleteAction() {
        delegate?.didTapDeleteItemAction(item: dataSource)
    }

    private func prepareData(with dataModel: DropDownItemViewModel?) {
        guard let dataModel = dataModel else { return }
        titleLabel.text = dataModel.itemTitle
    }
}
