//
//  StepDataModel.swift
//
//  Created by Moamen on 31/03/2024.
//

import UIKit

public class StepDataModel {
    public var stepId: Int
    public var stepTitle: String
    public var stepImage: UIImage?
    public var stepStatus: StepStatus

    public init(id: Int, title: String, image: UIImage?, status: StepStatus) {
        stepId = id
        stepTitle = title
        stepImage = image
        stepStatus = status
    }
}
