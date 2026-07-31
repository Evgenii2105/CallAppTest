//
//  CallBlockView.swift
//  CallAppTest
//
//  Created by Евгений Фомичев on 27.07.2026.
//

import Foundation

protocol CallBlockView: AnyObject {
    func showError(alert: AlertContentPresentable)
    func switchIsOff()
}
