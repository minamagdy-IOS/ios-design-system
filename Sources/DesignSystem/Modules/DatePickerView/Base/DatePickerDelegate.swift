//
//  DatePickerDelegate.swift
//
//  Created by Moamen on 07/05/2024.
//

import Foundation

public protocol DatePickerDelegate: AnyObject {
    func selectedDate(date: DateViewModel?)
}
