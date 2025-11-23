//
//  DropDownProtocols.swift
//
//  Created by Moamen on 28/04/2024.
//

import UIKit

public protocol DropDownItemStatusInterface {
    var backgroundColor: UIColor { get }
    var borderColor: UIColor { get }
    var titleColor: UIColor { get }
    var titleFont: UIFont { get }
}

public protocol DropDownDelegate: AnyObject {
    func selectedTap(tap: TabViewModel?)
    func selectedItem(item: DropDownItemViewModel?)
    func selectedItems(items: [DropDownItemViewModel]?)
}

public extension DropDownDelegate {
    func selectedTap(tap: TabViewModel?) {}
    func selectedItem(item: DropDownItemViewModel?) {}
    func selectedItems(items: [DropDownItemViewModel]?) {}
}

public protocol DropDownMultiSelectProtocol: AnyObject {
    func didTapDeleteItemAction(item: DropDownItemViewModel?)
}

public protocol DropDownViewModelProtocol: AnyObject {
    var isSearchHidden: Bool? { get set }
    var titleString: String? { get set }
    var tableView: UITableView? { get set }
    var categories: [TabViewModel]? { get set }
    var selectionType: DropDownSelectionTypes? { get set }
    var delegate: DropDownDelegate? { get set }
    var selectedItem: DropDownItemViewModel? { get set }
    var selectedItems: [DropDownItemViewModel]? { get set }
    func numberOfSections() -> Int
    func numberOfRowsInSection(at section: Int) -> Int
    func headerHeightForSection(at section: Int) -> CGFloat
    func rowHeightForSection(at indexPath: IndexPath) -> CGFloat
    func footerHeightForSection(at section: Int) -> CGFloat
    func setupCategoryDataSource(items: [TabViewModel]?)
    func setupDataSource(items: [DropDownItemViewModel]?)
    func dataSourceForIndex(at indexPath: IndexPath) -> DropDownItemViewModel
    func didSelectItem(at indexPath: IndexPath)
    func didSearchWith(searchText: String)
}
