//
//  StepperView.swift
//
//  Created by Moamen on 31/03/2024.
//

import UIKit
import UtilitiesKit

public class StepperView: UIView {
    // MARK: - Public Properties
    public var delegate: StepperViewDelegate?
    public var viewModel = StepperViewModel()
    public var isInteractionEnabled: Bool = false {
        didSet {
            collectionView.isUserInteractionEnabled = isInteractionEnabled
        }
    }
    public var isScrollEnabled: Bool = true {
        didSet {
            collectionView.isScrollEnabled = isScrollEnabled
        }
    }

    public var stepsDataSource: [StepDataModel] = [] {
        didSet {
            viewModel.setupDataSource(dataSource: stepsDataSource)
            collectionView.reloadData()
        }
    }
    
    // MARK: - Computed Views
    private lazy var stackView: UIStackView = {
        let stackView = UIStackView(arrangedSubviews: [collectionViewContainer, progressView])
        stackView.spacing = 6
        stackView.distribution = .fillProportionally
        stackView.alignment = .fill
        stackView.axis = .vertical
        return stackView
    }()

    private lazy var collectionViewContainer: UIView = {
        let view = UIView()
        view.backgroundColor  = .clear
        view.clipsToBounds = true
        view.setHeight(60)
        return view
    }()

    private lazy var collectionView: UICollectionView = {
        let layout = LocalizedCollectionView()
        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
        layout.scrollDirection = .horizontal
        collectionView.backgroundColor = .clear
        collectionView.showsHorizontalScrollIndicator = false
        return collectionView
    }()
    
    private lazy var progressView: UIProgressView = {
        let view = UIProgressView(progressViewStyle: .default)
        view.backgroundColor = .primaryLightColor
        view.trackTintColor = .clear
        view.progressTintColor = .clear
        view.addGradientProgressImage(colors: UIColor.primaryLinearGradient)
        view.setHeight(6)
        return view
    }()

    // MARK: - Initializers
    public init(dataSource: [StepDataModel] = []) {
        super.init(frame: .zero)
        stepsDataSource = dataSource
        start()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: - Private Methods
    private func start() {
        setupAppearance()
        addSubViews()
        setupConstraints()
        setupCollectionView()
    }
    
    private func setupAppearance() {
        backgroundColor = .clear
    }

    private func addSubViews() {
        addSubview(stackView)
        collectionViewContainer.addSubview(collectionView)
    }
    
    private func setupConstraints() {
        stackView.edgesToSuperView()
        collectionView.edgesToSuperView(padding: UIPadding(left: 16, right: 16))
    }

    private func setupCollectionView() {
        collectionView.delegate = self
        collectionView.dataSource = self
        collectionView.register(UINib(nibName: StepCollectionViewCell.nibName, bundle: .module), forCellWithReuseIdentifier: StepCollectionViewCell.id)
    }

    // MARK: - Public Methods
    public func didUserTapOnStep(at index: Int) {
        let indexPath = IndexPath(row: index, section: 0)
        viewModel.didSelectItem(at: indexPath)
        collectionView.reloadData()
        collectionView.scrollToItem(at: indexPath, at: .centeredHorizontally, animated: false)
        progressView.setProgress(viewModel.progressViewValue, animated: false)
        delegate?.didSelectItem(selectedModel: viewModel.selectedStep)
    }
}

extension StepperView: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    public func numberOfSections(in collectionView: UICollectionView) -> Int {
        return viewModel.numberOfSections
    }
    
    public func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return viewModel.numberOfRowsInSection
    }
    
    public func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: StepCollectionViewCell.id, for: indexPath) as! StepCollectionViewCell
        cell.configure(
            with: viewModel.dataSourceForIndex(at: indexPath),
            isFirstIndex: viewModel.isFirstIndex(indexPath: indexPath),
            isLastIndex: viewModel.isLastIndex(indexPath: indexPath))
        return cell
    }
    
    public func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return viewModel.calculateCellSize(collectionView, at: indexPath)
    }
    
    public func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        return viewModel.minimumLineSpacingForSection
    }
    
    public func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumInteritemSpacingForSectionAt section: Int) -> CGFloat {
        return viewModel.minimumInteritemSpacingForSection
    }

    public func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        viewModel.didSelectItem(at: indexPath)
        collectionView.reloadData()
        progressView.setProgress(viewModel.progressViewValue, animated: false)
        delegate?.didSelectItem(selectedModel: viewModel.selectedStep)
    }
}
