//
//  MessageViewModel.swift
//
//  Created by Moamen on 31/01/2024.
//

import Foundation
import UIKit

public struct MessageViewModel {
    var image: UIImage?
    var title: String?
    var subTitle: String?

    public init(image: UIImage?, title: String? = nil, subTitle: String? = nil) {
        self.image = image
        self.title = title
        self.subTitle = subTitle
    }
}
