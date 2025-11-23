//
//  DropDownViewModel.swift
//
//  Created by Moamen on 26/04/2024.
//

import UIKit
import UtilitiesKit

public class DropDownViewModel: DropDownViewModelProtocol {
    // MARK: - Private Variables
    private var dataSource: [DropDownItemViewModel] = []
    private var defaultDataSource: [DropDownItemViewModel] = []

    // MARK: - Computed Properties
    public var titleString: String?
    public var isSearchHidden: Bool?
    public var categories: [TabViewModel]?
    public weak var tableView: UITableView?
    public var selectedItem: DropDownItemViewModel?
    public var selectedItems: [DropDownItemViewModel]? = []
    public weak var delegate: DropDownDelegate?
    public var selectionType: DropDownSelectionTypes?

    // MARK: - Initialization
    public init() {}
    public init(
        selectionType: DropDownSelectionTypes?,
        items: [DropDownItemViewModel]?,
        categories: [TabViewModel]? = nil,
        delegate: DropDownDelegate?,
        isSearchHidden: Bool? = nil,
        title: String?
    ) {
        titleString = title
        dataSource = items ?? []
        self.delegate = delegate
        self.categories = categories
        self.selectionType = selectionType
        self.isSearchHidden = isSearchHidden
    }

    // MARK: - Public Methods
    public func numberOfSections() -> Int {
        return 1
    }

    public func numberOfRowsInSection(at section: Int) -> Int {
        return dataSource.count
    }
    
    public func headerHeightForSection(at section: Int) -> CGFloat {
        return 0
    }
    
    public func rowHeightForSection(at indexPath: IndexPath) -> CGFloat {
        return selectionType == .single ? 64 : UITableView.automaticDimension
    }
    
    public func footerHeightForSection(at section: Int) -> CGFloat {
        return 0
    }
    
    public func setupDataSource(items: [DropDownItemViewModel]?) {
        dataSource = items ?? []
        defaultDataSource = dataSource
        tableView?.reloadData()
    }

    public func setupCategoryDataSource(items: [TabViewModel]?) {
        categories = items
    }

    public func dataSourceForIndex(at indexPath: IndexPath) -> DropDownItemViewModel {
        return dataSource[indexPath.row]
    }

    public func didSelectItem(at indexPath: IndexPath) {
        if selectionType == .multiple {
            if dataSource[indexPath.row].itemStatus == .selected {
                dataSource[indexPath.row].itemStatus = .unSelected
                selectedItems?.removeAll { $0.itemId == dataSource[indexPath.row].itemId }
            } else {
                dataSource[indexPath.row].itemStatus = .selected
                selectedItems?.append(dataSource[indexPath.row])
            }
        } else {
            selectedItem = dataSource[indexPath.row]
            selectedItem?.itemStatus = .selected
            setupSelectedItem()
            delegate?.selectedItem(item: selectedItem)
        }
    }

    public func didSearchWith(searchText: String) {
        if searchText.isEmpty {
            dataSource = defaultDataSource
        } else {
            dataSource = defaultDataSource.filter { item in
                item.itemTitle?.range(of: searchText, options: .caseInsensitive) != nil
            }
        }
    }

    // MARK: - Private Methods
    private func setupSelectedItem() {
        guard let selectedItem = selectedItem else { return }
        for index in 0..<dataSource.count {
            if dataSource[index].itemId == selectedItem.itemId {
                dataSource[index].itemStatus = .selected
            } else {
                dataSource[index].itemStatus = .unSelected
            }
        }
    }
}
