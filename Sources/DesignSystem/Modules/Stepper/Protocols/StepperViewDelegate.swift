//
//  StepperViewDelegate.swift
//
//  Created by Moamen on 31/03/2024.
//

import Foundation

public protocol StepperViewDelegate: AnyObject {
    func didSelectItem(selectedModel: StepDataModel?)
}
