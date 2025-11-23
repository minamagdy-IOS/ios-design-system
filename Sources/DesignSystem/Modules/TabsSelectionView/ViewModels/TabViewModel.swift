//
//  TabViewModel.swift
//  
//  Created by Moamen on 12/10/2023.
//

import Foundation

public class TabViewModel {
    public var tapId: String?
    public var tapTitle: String?
    public var tapStatus: TabStatus
    
    public init(id: String?, title: String?, status: TabStatus) {
        tapId = id
        tapTitle = title
        tapStatus = status
    }
}
