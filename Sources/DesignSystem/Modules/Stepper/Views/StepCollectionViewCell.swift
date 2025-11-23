//
//  StepCollectionViewCell.swift
//
//  Created by Moamen on 23/04/2024.
//

import UIKit
import UtilitiesKit

class StepCollectionViewCell: UICollectionViewCell {
    // MARK: - Outlets
    @IBOutlet private weak var containerView: UIView!
    @IBOutlet private weak var stepTitleLabel: UILabel!
    @IBOutlet private weak var stepImageView: UIImageView!
    @IBOutlet private weak var stepLeftSeperatorView: UIView!
    @IBOutlet private weak var stepRightSeperatorView: UIView!

    // MARK: - Properties
    private var statusInfo: StepStatusInterface?
    private let statusFactory = StepStatusFactory()
    
    class var id: String {
        return "StepCollectionViewCell"
    }
    
    class var nibName: String {
        return "StepCollectionViewCell"
    }
    
    // MARK: - LifeCycle
    override func awakeFromNib() {
        super.awakeFromNib()
        setupAppearance()
    }
    
    // MARK: - Private Methods
    private func setupAppearance() {
        containerView.backgroundColor = .clear
    }

    // MARK: - Public Methods
    public func switchStatus(status: StepStatus) {
        statusInfo = statusFactory.createStatus(for: status)
        if status == .Visited ||  status == .Current {
            stepImageView.image = UIImage(named: "visited_step_icon", in: .module, compatibleWith: nil)
        }
        stepTitleLabel.textColor = statusInfo?.titleColor
        stepTitleLabel.font = statusInfo?.titleFont
        stepLeftSeperatorView.backgroundColor = statusInfo?.leftSeperatorColor
        stepRightSeperatorView.backgroundColor = statusInfo?.rightseperatorColor
    }

    public func configure(with dataModel: StepDataModel?, isFirstIndex: Bool = false, isLastIndex: Bool = false) {
        guard let dataModel = dataModel else { return }
        stepTitleLabel.text = dataModel.stepTitle
        stepImageView.image = dataModel.stepImage
        stepLeftSeperatorView.isHidden = isFirstIndex
        stepRightSeperatorView.isHidden = isLastIndex
        switchStatus(status: dataModel.stepStatus)
    }
}
