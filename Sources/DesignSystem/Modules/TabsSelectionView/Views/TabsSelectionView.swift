//
//  TabsSelectionView.swift
//  
//  Created by Moamen on 12/10/2023.
//

import UIKit
import UtilitiesKit

public class TabsSelectionView: UIView {
    // MARK: - Public Properties
    public weak var delegate: TabsSelectionViewDelegate?
    public var customCellWidth: CGFloat?
    public var minimumLineSpacingForSection: CGFloat = 8.0
    public var minimumInteritemSpacingForSection: CGFloat = 8.0
    public var tabsDataSource: [TabViewModel] = [] {
        didSet {
            collectionView.reloadData()
        }
    }

    public var title: String? {
        didSet {
            updateTitleLabel()
        }
    }

    public var attributedTitle: NSAttributedString? {
        didSet {
            updateTitleLabel()
        }
    }

    public var isRequired: Bool = false {
        didSet {
            updateIsRequiredField()
        }
    }

    // MARK: - Private Properties
    private var stateInfo: TabStatusInterface?
    private let stateFactory = TabStatusFactory()

    // MARK: - Computed Properties
    private lazy var containerStackView: UIStackView = {
        let stackView = UIStackView(arrangedSubviews: [titleView, collectionView])
        stackView.alignment = .fill
        stackView.distribution = .fill
        stackView.axis = .vertical
        return stackView
    }()

    private lazy var titleView: UIView = {
        let view = UIView()
        view.isHidden = true
        view.backgroundColor = .clear
        return view
    }()

    private lazy var titleLabel: UILabel = {
        let label = UILabel()
        return label
    }()

    private lazy var collectionView: UICollectionView = {
        let layout = LocalizedCollectionView()
        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
        collectionView.bouncesZoom = true
        layout.scrollDirection = .horizontal
        collectionView.backgroundColor = .clear
        collectionView.alwaysBounceHorizontal = false
        collectionView.showsHorizontalScrollIndicator = false
        return collectionView
    }()

    // MARK: - Initializers
    public init(
        dataSource: [TabViewModel] = [],
        tabsHeight: CGFloat = 36,
        title: String? = nil,
        attributedTitle: NSAttributedString? = nil,
        isRequired: Bool = false
    ) {
        super.init(frame: .zero)
        self.tabsDataSource = dataSource
        self.title = title
        self.attributedTitle = attributedTitle
        self.isRequired = isRequired
        collectionView.setHeight(tabsHeight)
        start()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Private Methods
    private func start() {
        backgroundColor = .clear
        addSubviews()
        setupConstraints()
        setupCollectionView()
        updateTitleLabel()
        updateIsRequiredField()
    }

    private func addSubviews() {
        addSubview(containerStackView)
        titleView.addSubview(titleLabel)
    }

    private func setupConstraints() {
        containerStackView.edgesToSuperView()
        titleLabel.edgesToSuperView(padding: UIPadding(bottom: 12))
    }

    private func setupCollectionView() {
        collectionView.delegate = self
        collectionView.dataSource = self
        collectionView.register(TabCollectionViewCell.self, forCellWithReuseIdentifier: TabCollectionViewCell.className)
    }

    private func calculateCellSize(at indexPath: IndexPath) -> CGSize {
        if let width = customCellWidth {
            return CGSize(width: width, height: collectionView.frame.height)
        } else {
            let width = (tabsDataSource[indexPath.row].tapTitle?.width(withConstraintedHeight: 20, font: .H7) ?? 0) + 30
            return CGSize(width: width, height: collectionView.frame.height)
        }
    }

    private func setupSelectedItem(selectedItem: TabViewModel?) {
        guard let selectedItem = selectedItem else { return }
        for index in 0..<tabsDataSource.count {
            tabsDataSource[index].tapStatus = (tabsDataSource[index].tapId == selectedItem.tapId) ? .selected : .unSelected
        }
        collectionView.reloadData()
        delegate?.didSelectTap(selectedTap: selectedItem)
    }

    private func updateTitleLabel() {
        titleLabel.attributedText = attributedTitle ?? NSAttributedString(string: title ?? "", attributes: [.font: UIFont.H7, .foregroundColor: UIColor.textTitleColor])
        titleView.isHidden = title == nil && attributedTitle == nil
    }

    private func updateIsRequiredField() {
        guard let name = title else { return }
        let description = isRequired ? "\(name) \("*")" : "\(name)"
        let paragraphStyle = NSMutableParagraphStyle()
        paragraphStyle.lineSpacing = 2
        let attributedString = NSMutableAttributedString(
            string: description,
            attributes: [.paragraphStyle: paragraphStyle])
        attributedString.applyAttributedString(
            font: .H7,
            color: .textTitleColor,
            subString: name)
        if isRequired {
            attributedString.applyAttributedString(
                font: .H7,
                color: .errorAlertColor,
                subString: "*")
        }
        attributedTitle = attributedString
        updateTitleLabel()
    }
}

extension TabsSelectionView: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    public func numberOfSections(in collectionView: UICollectionView) -> Int {
        return 1
    }

    public func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return tabsDataSource.count
    }

    public func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(
            withReuseIdentifier: TabCollectionViewCell.className,
            for: indexPath) as? TabCollectionViewCell else {
            return UICollectionViewCell()
        }
        cell.configure(with: tabsDataSource[indexPath.row])
        return cell
    }

    public func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return calculateCellSize(at: indexPath)
    }

    public func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        return minimumLineSpacingForSection
    }

    public func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumInteritemSpacingForSectionAt section: Int) -> CGFloat {
        return minimumInteritemSpacingForSection
    }

    public func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let model = tabsDataSource[indexPath.row]
        setupSelectedItem(selectedItem: model)
        collectionView.scrollToItem(at: indexPath, at: .centeredHorizontally, animated: true)
    }
}
