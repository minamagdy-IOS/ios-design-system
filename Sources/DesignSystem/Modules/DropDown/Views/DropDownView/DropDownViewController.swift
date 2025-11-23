//
//  DropDownViewController.swift
//  
//  Created by Moamen on 28/04/2024.
//

import UIKit
import UtilitiesKit

public class DropDownViewController: UIViewController {
    // MARK: - init Module
    static public func initModule(viewModel: DropDownViewModelProtocol?) -> UIViewController {
        let view = DropDownViewController(nibName: nil, bundle: nil)
        view.configureDropDown(viewModel: viewModel)
        return view
    }

    // MARK: - Properties
    private var viewModel: DropDownViewModelProtocol?

    // MARK: - Computed Variables
    private lazy var titleLabel: UILabel = {
        let label = UILabel()
        label.font = .H2
        label.textColor = .textTitleColor
        return label
    }()

    private lazy var containerStackView: UIStackView = {
        let stackView = UIStackView(arrangedSubviews: [tabsView, searchBarView, tableView])
        stackView.axis = .vertical
        stackView.alignment = .fill
        stackView.distribution = .fill
        return stackView
    }()

    private lazy var tabsView: TabsSelectionView = {
        let view = TabsSelectionView()
        view.delegate = self
        view.isHidden = true
        view.backgroundColor = .clear
        return view
    }()

    private lazy var searchBarView: SearchBar = {
        let search = SearchBar()
        search.delegate = self
        search.isHidden = true
        return search
    }()

    private lazy var tableView: UITableView = {
        let tableView = UITableView(frame: .zero, style: .plain)
        tableView.backgroundColor = .clear
        tableView.separatorStyle = .none
        tableView.estimatedSectionHeaderHeight = 0
        tableView.estimatedSectionFooterHeight = 0
        tableView.showsVerticalScrollIndicator = false
        return tableView
    }()
    
    private lazy var bottomContainerView: UIView = {
        let view = UIView(frame: .zero)
        view.backgroundColor = .whiteColor
        return view
    }()

    private lazy var actionButton: Button = {
        let button = Button(theme: .primary, size: .medium, status: .enabled)
        button.addTarget(self, action: #selector(actionButtonDidTap), for: .touchUpInside)
        button.setTitle("drop_down_action_button_key".localized, for: .normal)
        return button
    }()

    func configureDropDown(viewModel: DropDownViewModelProtocol?) {
        self.viewModel = viewModel
        self.viewModel?.tableView = tableView
        if viewModel?.selectionType == .single {
            tableView.contentInset = .zero
            bottomContainerView.isHidden = true
        } else {
            tableView.contentInset = .init(top: 0, left: 0, bottom: 60, right: 0)
            bottomContainerView.isHidden = false
        }
        setupTabsView()
        titleLabel.text = viewModel?.titleString
        searchBarView.isHidden = viewModel?.isSearchHidden ?? true
        tableView.reloadData()
    }
}

// MARK: - View controller lifecycle methods
extension DropDownViewController {
    override public func viewDidLoad() {
        super.viewDidLoad()
        setupAppearance()
        setupSubViews()
        setupConstraints()
        assignDelegates()
        registerCells()
    }
}

// MARK: - Private Methods
extension DropDownViewController {
    private func setupAppearance() {
        view.backgroundColor = .whiteColor
    }

    private func assignDelegates() {
        tableView.delegate = self
        tableView.dataSource = self
    }

    private func registerCells() {
        tableView.register(DropDownTableViewCell.self, forCellReuseIdentifier: DropDownTableViewCell.className)
        tableView.register(DropDownMultiSelectTableViewCell.self, forCellReuseIdentifier: DropDownMultiSelectTableViewCell.className)
        
    }

    private func setupSubViews() {
        view.addSubviews([
            titleLabel,
            containerStackView,
            bottomContainerView
        ])
        bottomContainerView.addSubviews([actionButton])
    }

    private func setupConstraints() {
        titleLabel.anchor(
            top: view.topAnchor,
            bottom: containerStackView.topAnchor,
            leading: view.leadingAnchor,
            trailing: view.trailingAnchor,
            padding: UIPadding(top: 16, left: 16, bottom: 16, right: 16))
        containerStackView.anchor(
            top: titleLabel.bottomAnchor,
            bottom: view.bottomAnchor,
            leading: view.leadingAnchor,
            trailing: view.trailingAnchor,
            padding: UIPadding(top: 16, left: 16, bottom: 16, right: 16))
        bottomContainerView.edgesToSuperView(exclude: .top)
        actionButton.edgesToSuperView(padding: UIPadding(top: 16, left: 16, bottom: 32, right: 16))
    }

    private func setupTabsView() {
        guard let categories = viewModel?.categories else { return }
        tabsView.tabsDataSource = categories
        tabsView.isHidden = false
        containerStackView.spacing = categories.isEmpty ? 0 : 16
    }

    @objc private func actionButtonDidTap() {
        viewModel?.delegate?.selectedItems(items: viewModel?.selectedItems)
        dismiss(animated: true)
    }
}

extension DropDownViewController: UITableViewDelegate, UITableViewDataSource {
    public func numberOfSections(in tableView: UITableView) -> Int {
        return viewModel?.numberOfSections() ?? 0
    }

    public func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel?.numberOfRowsInSection(at: section) ?? 0
    }

    public func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if viewModel?.selectionType == .single {
            let cell = tableView.dequeueReusableCell(withIdentifier: DropDownTableViewCell.className, for: indexPath) as? DropDownTableViewCell
            cell?.configure(with: viewModel?.dataSourceForIndex(at: indexPath))
            return cell ?? UITableViewCell()
        } else {
            let cell = tableView.dequeueReusableCell(withIdentifier: DropDownMultiSelectTableViewCell.className, for: indexPath) as? DropDownMultiSelectTableViewCell
            cell?.configure(with: viewModel?.dataSourceForIndex(at: indexPath))
            return cell ?? UITableViewCell()
        }
    }

    public func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        return viewModel?.headerHeightForSection(at: section) ?? 0
    }

    public func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return viewModel?.rowHeightForSection(at: indexPath) ?? 0
    }

    public func tableView(_ tableView: UITableView, heightForFooterInSection section: Int) -> CGFloat {
        return viewModel?.footerHeightForSection(at: section) ?? 0
    }

    public func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        viewModel?.didSelectItem(at: indexPath)
        tableView.reloadData()
        if viewModel?.selectionType == .single {
            dismiss(animated: true)
        }
    }
}

extension DropDownViewController: TabsSelectionViewDelegate {
    public func didSelectTap(selectedTap: TabViewModel?) {
        viewModel?.delegate?.selectedTap(tap: selectedTap)
        tableView.reloadData()
    }
}

// MARK: - SearchBar Delegate
extension DropDownViewController: UISearchBarDelegate {
    public func searchBarShouldBeginEditing(_ searchBar: UISearchBar) -> Bool {
        searchBar.textField?.addBorderWith(width: 1, color: .primaryColor)
        return true
    }

    public func searchBarShouldEndEditing(_ searchBar: UISearchBar) -> Bool {
        guard let text = searchBar.text?.trimmed(), text.isEmpty else { return false }
        searchBar.textField?.addBorderWith(width: 1, color: .borderColor)
        return true
    }

    public func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        guard let text = searchBar.text?.trimmed() else { return }
        viewModel?.didSearchWith(searchText: text)
        tableView.reloadData()
    }

    public func searchBarSearchButtonClicked(_ searchBar: UISearchBar) {
        guard let text = searchBar.text?.trimmed() else { return }
        searchBar.resignFirstResponder()
        viewModel?.didSearchWith(searchText: text)
        tableView.reloadData()
    }
}
