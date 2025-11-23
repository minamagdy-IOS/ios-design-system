//
//  DateViewModel.swift
//
//  Created by Moamen on 07/05/2024.
//

import Foundation

public class DateViewModel {
    public var date: Date?
    public var calendar: Calendar?

    public init(date: Date?, calendar: Calendar?) {
        self.date = date
        self.calendar = calendar
    }
}
