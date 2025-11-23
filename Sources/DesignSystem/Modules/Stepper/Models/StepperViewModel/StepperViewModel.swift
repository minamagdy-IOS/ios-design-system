//
//  StepperViewModel.swift
//
//  Created by Moamen on 24/04/2024.
//

import UIKit
import UtilitiesKit

public class StepperViewModel {
    // MARK: - Private Variables
    private var dataSource: [StepDataModel] = []
    var selectedStep: StepDataModel?
    var progressViewValue: Float = 0.0
 
    // MARK: - Computed Properties
    var numberOfSections: Int {
        return 1
    }

    var numberOfRowsInSection: Int {
        return dataSource.count
    }

    var minimumLineSpacingForSection: CGFloat {
        return 0
    }

    var minimumInteritemSpacingForSection: CGFloat {
        return 0
    }

    // MARK: - Public Methods
    func setupDataSource(dataSource: [StepDataModel]) {
        self.dataSource = dataSource
    }

    func calculateCellSize(_ collectionView: UICollectionView, at indexPath: IndexPath) -> CGSize {
        return CGSize(width: 80, height: collectionView.frame.height)
    }

    func dataSourceForIndex(at indexPath: IndexPath) -> StepDataModel {
        return dataSource[indexPath.row]
    }
    
    func isFirstIndex(indexPath: IndexPath) -> Bool {
        if indexPath.row == 0 {
            return true
        }
        return false
    }

    func isLastIndex(indexPath: IndexPath) -> Bool {
        if  indexPath.row == dataSource.count - 1 {
            return true
        }
        return false
    }

    func didSelectItem(at indexPath: IndexPath) {
        //if (dataSource[indexPath.row].stepStatus == .Unvisited) && (dataSource[indexPath.row - 1].stepStatus == .Current) {
        setupSelectStep(at: indexPath.row)
        //}
    }

    // MARK: - Private Methods
    private func setupSelectStep(at index: Int) {
        for i in 0..<dataSource.count {
            if dataSource[i].stepId == (index + 1) {
                dataSource[i].stepStatus = .Current
                selectedStep = dataSource[i]
            } else if dataSource[i].stepId < (index + 1) {
                dataSource[i].stepStatus = .Visited
            } else {
                dataSource[i].stepStatus = .Unvisited
            }
        }
        didUpdateProgressValue()
    }

    private func didUpdateProgressValue() {
        let filteredArray = dataSource.filter { item in
            return item.stepStatus == .Current || item.stepStatus == .Visited
        }
        progressViewValue = Float(filteredArray.count) / Float(dataSource.count)
    }
}
