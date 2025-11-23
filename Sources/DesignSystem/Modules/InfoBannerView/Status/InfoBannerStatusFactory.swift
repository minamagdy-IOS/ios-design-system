//
//  InfoBannerStatusFactory.swift
//
//  Created by Moamen on 01/05/2024.
//

import Foundation

class InfoBannerStatusFactory {
    func createStatus(for status: InfoBannerStatus) -> InfoBannerStatusInterface {
        switch status {
        case .default: return InfoBannerDefaultStatus()
        case .disabled: return InfoBannerDisabledStatus()
        case .error: return InfoBannerErrorStatus()
        }
    }
}
