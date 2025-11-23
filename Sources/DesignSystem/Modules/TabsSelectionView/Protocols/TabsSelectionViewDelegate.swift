//
//  TabsSelectionViewDelegate.swift
//
//  Created by Moamen on 12/10/2023.
//

import Foundation

public protocol TabsSelectionViewDelegate: AnyObject {
    func didSelectTap(selectedTap: TabViewModel?)
}
