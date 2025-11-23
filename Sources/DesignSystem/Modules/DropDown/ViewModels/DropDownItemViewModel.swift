//
//  DropDownItemViewModel.swift
//
//  Created by Moamen on 26/04/2024.
//

import Foundation

public class DropDownItemViewModel {
    public var itemId: String?
    public var itemTitle: String?
    public var itemStatus: DropDownItemStatus
    
    public init(id: String?, title: String?, status: DropDownItemStatus = .unSelected) {
        itemId = id
        itemTitle = title
        itemStatus = status
    }
}
