//
//  InfoBannerView.swift
//  DesignSystem
//
//  Created by Moamen on 01/05/2024.
//

import UIKit
import UtilitiesKit

public class InfoBannerView: UIView {
    // MARK: - Private Properties
    private var statusFactory = InfoBannerStatusFactory()
    private var statusInfo: InfoBannerStatusInterface?

    // MARK: - Computed Variables
    private lazy var containerView: UIView = {
        let view = UIView()
        view.clipsToBounds = true
        view.addCornerRadius(8)
        view.addTapGesture(target: self, action: #selector(containerViewDidTap))
        return view
    }()

    private lazy var titleLabel: UILabel = {
        let label = UILabel()
        label.font = .Body3
        label.numberOfLines = 0
        label.textAlignment = .center
        return label
    }()

    // MARK: - Public Properties
    public var delegate: InfoBannerViewDelegate?
    public var title: String? {
        didSet {
            titleLabel.text = title
        }
    }

    //MARK: - Initialization
    public init(
        title: String? = nil,
        status: InfoBannerStatus = .default
    ) {
        super.init(frame: .zero)
        titleLabel.text = title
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
        backgroundColor = .clear
        buildStatus()
        setupSubViews()
        setupConstraints()
    }

    private func setupSubViews() {
        addSubview(containerView)
        containerView.addSubview(titleLabel)
    }

    private func setupConstraints() {
        containerView.edgesToSuperView()
        titleLabel.edgesToSuperView(padding: UIPadding(top: 8, left: 16, bottom: 8, right: 16))
    }

    private func buildStatus() {
        titleLabel.textColor = statusInfo?.titleColor
        containerView.backgroundColor = statusInfo?.backgroundColor
        containerView.addBorderWith(width: 1, color: statusInfo?.borderColor ?? .clear)
    }

    @objc private func containerViewDidTap() {
        containerView.pop()
        delegate?.didTapOnInfoBanner()
    }

    // MARK: - Public Methods
    public func changeStatus(to status: InfoBannerStatus) {
        statusInfo = statusFactory.createStatus(for: status)
        buildStatus()
    }
}
