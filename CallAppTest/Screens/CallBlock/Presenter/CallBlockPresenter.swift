//
//  CallBlockPresenter.swift
//  CallAppTest
//
//  Created by Евгений Фомичев on 27.07.2026.
//

import Foundation

protocol CallBlockPresenter: AnyObject {
    func openSettings()
    func checkExtensionStatus(completion: @escaping (Bool) -> Void)
    func showSettingsAlert()
    func callDirectoryManager()
}
