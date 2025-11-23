//
//  MessageStackView.swift
//
//  Created by Moamen on 31/01/2024.
//

import UIKit
import UtilitiesKit

public class MessageStackView: UIStackView {
    // MARK: - Pribate Properties
    private var viewModel: MessageViewModel?
    private var sizeInfo: MessageSizeProtocol?
    private var sizeFactory: MessageSizeFactory = MessageSizeFactory()
    
    // MARK: - Public Properties
    public var title: String? {
        willSet {
            titleLabel.text = newValue
        }
    }
    
    public var subTitle: String? {
        willSet {
            subTitleLabel.text = newValue
        }
    }
    
    lazy var imageView: UIImageView = {
        let imgView = UIImageView()
        imgView.image = viewModel?.image
        imgView.frame.size = sizeInfo!.imgSize
        return imgView
    }()
    
    lazy var titleLabel: UILabel = {
        let label = UILabel()
        label.textColor = .textTitleColor
        label.textAlignment = .center
        label.text = viewModel?.title
        label.numberOfLines = 0
        label.font = sizeInfo?.titleFont
        label.lineBreakMode = .byWordWrapping
        return label
    }()
    
   lazy var subTitleLabel: UILabel = {
        let label = UILabel()
        label.textColor = .textSubTitleColor
        label.textAlignment = .center
        label.text = viewModel?.subTitle
        label.font = sizeInfo?.subTitleFont
        label.numberOfLines = 0
        label.lineBreakMode = .byWordWrapping
        label.sizeToFit()
        return label
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
    }
    
    public init(size: MessageSize = .large, with viewModel: MessageViewModel) {
        super.init(frame: .zero)
        self.sizeInfo = sizeFactory.createSize(for: size)
        self.viewModel = viewModel
        setupStackView()
        
    }
    
    required init(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupStackView() {
        self.axis = .vertical
        self.spacing = 16.0
        self.alignment = .center
        self.distribution = .fill
        if let _ = viewModel?.image {
            imageView.set(width: sizeInfo?.imgSize.width ?? 0, height: sizeInfo?.imgSize.height ?? 0)
            self.addArrangedSubview(imageView)
        }
        self.addArrangedSubview(titleLabel)
        self.addArrangedSubview(subTitleLabel)
    }
    
}
