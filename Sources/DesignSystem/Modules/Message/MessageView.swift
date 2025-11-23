//
//  MessageView.swift
//
//  Created by Moamen on 25/08/2024.
//

import UIKit
import UtilitiesKit

/// I will remvoe MessageStackView and use this in the future
public class MessageView: UIView {
    // MARK: - Private Properties
    private var sizeInfo: MessageSizeProtocol?
    private var sizeFactory = MessageSizeFactory()

    // MARK: - Computed Variables
    private lazy var containerStackView: UIStackView = {
        let stackView = UIStackView(arrangedSubviews: [imageView, titleLabel, subTitleLabel])
        stackView.spacing = 8
        stackView.axis = .vertical
        stackView.alignment = .center
        stackView.backgroundColor = .clear
        stackView.distribution = .fillProportionally
        return stackView
    }()

    private lazy var imageView: UIImageView = {
        let imgView = UIImageView()
        return imgView
    }()

    private lazy var titleLabel: UILabel = {
        let label = UILabel()
        label.numberOfLines = 0
        label.textAlignment = .center
        label.lineBreakMode = .byWordWrapping
        return label
    }()

    private lazy var subTitleLabel: UILabel = {
        let label = UILabel()
        label.numberOfLines = 0
        label.textAlignment = .center
        label.lineBreakMode = .byWordWrapping
        label.sizeToFit()
        return label
    }()

    // MARK: - Public Properties
    public var viewModel: MessageViewModel? {
        didSet {
            setupInfoData()
        }
    }

    //MARK: - Initialization
    public init(size: MessageSize = .large) {
        super.init(frame: .zero)
        sizeInfo = sizeFactory.createSize(for: size)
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
        addSubview(containerStackView)
    }

    private func setupConstraints() {
        containerStackView.edgesToSuperView()
    }

    private func setupInfoData() {
        titleLabel.text = viewModel?.title
        subTitleLabel.text = viewModel?.subTitle
        if let image = viewModel?.image {
            imageView.isHidden = false
            imageView.image = image
        } else {
            imageView.isHidden = true
        }
    }

    private func buildSize() {
        titleLabel.font = sizeInfo?.titleFont
        subTitleLabel.font = sizeInfo?.subTitleFont
        imageView.set(width: sizeInfo?.imgSize.width ?? 0, height: sizeInfo?.imgSize.height ?? 0)
    }

    private func buildState() {
        titleLabel.textColor = .textTitleColor
        subTitleLabel.textColor = .textSubTitleColor
    }

    // MARK: - Public Methods
    public func changeSize(to size: MessageSize) {
        sizeInfo = sizeFactory.createSize(for: size)
        buildSize()
    }
}
