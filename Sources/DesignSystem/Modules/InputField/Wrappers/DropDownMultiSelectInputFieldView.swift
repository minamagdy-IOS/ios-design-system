//
//  DropDownMultiSelectInputFieldView.swift
//
//  Created by Moamen on 10/06/2024.
//

import UIKit
import UtilitiesKit

public class DropDownMultiSelectInputFieldView: UIView {
    // MARK: - Private Properties
    private var selectedItemDataSource: [DropDownItemViewModel] = [] {
        didSet {
            collectionView.reloadData()
            updateCollectionViewHeight()
            delegate?.selectedItems(items: selectedItemDataSource)
        }
    }

    // MARK: - Public Properties
    public weak var delegate: DropDownMultiSelectInputFieldViewDelegate?
    public var minimumLineSpacingForSection: CGFloat = 4.0
    public var minimumInteritemSpacingForSection: CGFloat = 4.0
    public var isScrollEnabled: Bool = false {
        didSet {
            collectionView.isScrollEnabled = isScrollEnabled
        }
    }

    public var dataSource: [DropDownItemViewModel]? {
        didSet {
            inputField.dataSource = dataSource
        }
    }

    public var isSearchHidden: Bool? {
        didSet {
            inputField.isSearchHidden = isSearchHidden
        }
    }

    public var categories: [TabViewModel]? {
        didSet {
            inputField.categories = categories
        }
    }

    public var title: String? {
        didSet {
            inputField.title = title
        }
    }

    public var attributedTitle: NSAttributedString? {
        didSet {
            inputField.attributedTitle = attributedTitle
        }
    }

    public var text: String? {
        didSet {
            inputField.text = text
        }
    }

    public var placeholder: String? {
        didSet {
            inputField.placeholder = placeholder
        }
    }

    public var isRequired: Bool = false {
        didSet {
            inputField.isRequired = isRequired
        }
    }
    
    
    public var hintMessage: String? {
        didSet {
            inputField.inputFieldMessage = hintMessage
        }
    }

    // MARK: - Computed Views
    private lazy var inputField: DropDownInputFieldView = {
        let inputFieldView = DropDownInputFieldView(selectionType: .multiple)
        inputFieldView.delegate = self
        inputFieldView.bottomSheetViewHeight = 600
        return inputFieldView
    }()

    private lazy var collectionView: UICollectionView = {
        let layout = LocalizedCollectionView()
        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
        layout.scrollDirection = .vertical
        collectionView.backgroundColor = .clear
        collectionView.showsVerticalScrollIndicator = false
        return collectionView
    }()

    // MARK: - Initializers
    public init() {
        super.init(frame: .zero)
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
        addSubviews([inputField, collectionView])
    }
    
    private func setupConstraints() {
        inputField.anchor(
            top: self.topAnchor,
            bottom: collectionView.topAnchor,
            leading: self.leadingAnchor,
            trailing: self.trailingAnchor,
            padding: UIPadding(bottom: 8))
        collectionView.anchor(
            top: inputField.bottomAnchor,
            bottom: self.bottomAnchor,
            leading: self.leadingAnchor,
            trailing: self.trailingAnchor,
            padding: UIPadding(top: 8))
    }

    private func setupCollectionView() {
        collectionView.delegate = self
        collectionView.dataSource = self
        collectionView.register(DropDownMultiSelectCollectionViewCell.self, forCellWithReuseIdentifier: DropDownMultiSelectCollectionViewCell.className)
    }

    private func updateCollectionViewHeight() {
        let height = collectionView.collectionViewLayout.collectionViewContentSize.height
        collectionView.constrainHeight(constant: height)
        collectionView.layoutIfNeeded()
    }

    private func calculateCellSize(at indexPath: IndexPath) -> CGSize {
        let text = selectedItemDataSource[indexPath.row].itemTitle ?? ""
        let textSize = text.size(font: .Body3, width: collectionView.bounds.width)
        return CGSize(width: textSize.width + 50, height: textSize.height + 36)
    }

    func didDeleteSelectedItem(item: DropDownItemViewModel?) {
        inputField.selectedItems?.removeAll { $0.itemId == item?.itemId }
        if let index = dataSource?.firstIndex(where: { $0.itemId == item?.itemId }) {
            dataSource?[index].itemStatus = .unSelected
        }
    }
}

// MARK: - InputField delegate
extension DropDownMultiSelectInputFieldView: InputFieldDelegate {
    public func endEditing(view: InputFieldView) {
        selectedItemDataSource = inputField.selectedItems ?? []
        delegate?.selectedTap(tap: inputField.selectedTap)
    }
}

extension DropDownMultiSelectInputFieldView: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    public func numberOfSections(in collectionView: UICollectionView) -> Int {
        return 1
    }
    
    public func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return selectedItemDataSource.count
    }
    
    public func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: DropDownMultiSelectCollectionViewCell.className, for: indexPath) as! DropDownMultiSelectCollectionViewCell
        cell.delegate = self
        cell.dataSource = selectedItemDataSource[indexPath.row]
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
}

extension DropDownMultiSelectInputFieldView: DropDownMultiSelectProtocol {
    public func didTapDeleteItemAction(item: DropDownItemViewModel?) {
        didDeleteSelectedItem(item: item)
    }
}
