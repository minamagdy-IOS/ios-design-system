//
//  BottomSheetViewController.swift
//
//  Created by Moamen on 14/02/2023.
//

import UIKit
import UtilitiesKit
import FittedSheets

public enum BottomSheetSize {
    case fixed(CGFloat)
    case intrinsic
    case screenPercent(Float)
}

public class BottomSheetViewController: UIViewController {
    
    // MARK: - Views
    private let notchView: UIView = {
        let view = UIView()
        view.backgroundColor = .borderColor
        view.layer.cornerRadius = 4
        return view
    }()
    
    private let sheetTitleLabel: UILabel = {
        let label = UILabel()
        label.textColor = .textTitleColor
        label.font = .H2
        label.textAlignment = .center
        return label
    }()
    
    // MARK: - Properties
    private var canvasView: UIView!
    private var sheetTitle: String?
    
    // MARK: - Initializers
    public init(canvasView: UIView, title: String? = nil) {
        super.init(nibName: nil, bundle: nil)
        self.canvasView = canvasView
        sheetTitle = title
    }
    
    public convenience init(viewController: UIViewController) {
        self.init(canvasView: viewController.view)
        addChild(viewController)
        viewController.didMove(toParent: self)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: - Controller LifeCycle
    
    public override func viewDidLoad() {
        super.viewDidLoad()
        setupSubViews()
        setupConstraints()
        setupAppearance()
    }
    
    // MARK: - Methods
    private func setupSubViews() {
        view.addSubview(notchView)
        view.addSubview(canvasView)
        view.addSubview(sheetTitleLabel)
    }
    
    private func setupConstraints() {
        notchView.anchor(top: view.topAnchor, padding: UIPadding(top: 16), width: 56, height: 4)
        notchView.centerHorizontally()
        let titleTopPadding = sheetTitleLabel.topAnchor.constraint(equalTo: notchView.bottomAnchor, constant: 0)
        if sheetTitle != nil { titleTopPadding.constant = 16 }
        titleTopPadding.isActive = true
        sheetTitleLabel.anchor(leading: view.leadingAnchor, trailing: view.trailingAnchor, padding: UIPadding(left: 16, right: 16))
        canvasView.anchor(bottom: view.bottomAnchor, leading: view.leadingAnchor, trailing: view.trailingAnchor)
        let canvasTopPadding = canvasView.topAnchor.constraint(equalTo: sheetTitleLabel.bottomAnchor, constant: 0)
        if sheetTitle != nil { canvasTopPadding.constant = 16 }
        canvasTopPadding.isActive = true
    }
    
    public func present(in parent: UIViewController, size: BottomSheetSize = .intrinsic) {
        let options = SheetOptions(pullBarHeight: 0, shrinkPresentingViewController: false)
        let sheetSizes = getSheetSize(from: size)
        let sheetController = SheetViewController(controller: self, sizes: sheetSizes, options: options)
        sheetController.cornerRadius = 16
        sheetController.contentBackgroundColor = .whiteColor
        parent.present(sheetController, animated: true)
    }
    
    private func getSheetSize(from requiredSize: BottomSheetSize) -> [SheetSize] {
        switch requiredSize {
        case .fixed(let size):
            return [.fixed(size)]
        case .intrinsic:
            return [.intrinsic]
        case .screenPercent(let percent):
            return [.percent(percent), .marginFromTop(100)]
        }
    }
    
    private func setupAppearance() {
        sheetTitleLabel.text = sheetTitle
    }
    
}
