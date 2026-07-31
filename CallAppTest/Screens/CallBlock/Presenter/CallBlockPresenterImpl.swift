//
//  CallBlockPresenterImpl.swift
//  CallAppTest
//
//  Created by Евгений Фомичев on 27.07.2026.
//

import UIKit
import CallKit

final class CallBlockPresenterImpl: CallBlockPresenter {
    
    weak var view: CallBlockView?
    private let alertFactory: AlertFactoryService
    private let extensionIdentifier = "com.EvgenyiF.CallAppTest.CallDirectoryHandler"
    
    init(alertFactory: AlertFactoryService) {
        self.alertFactory = alertFactory
    }
    
    func openSettings() {
        CXCallDirectoryManager.sharedInstance.openSettings { success in
            if (success != nil) {
                print("Настройки открыты")
            }
        }
    }
    
    func checkExtensionStatus(completion: @escaping (Bool) -> Void) {
        CXCallDirectoryManager.sharedInstance.getEnabledStatusForExtension(withIdentifier: extensionIdentifier) { status, error in
            DispatchQueue.main.async {
                if let error = error {
                    print("Ошибка получения статуса: \(error.localizedDescription)")
                    completion(false)
                    return
                }
                completion(status == .enabled)
            }
        }
    }
    
    func callDirectoryManager() {
        CXCallDirectoryManager.sharedInstance.reloadExtension(withIdentifier: extensionIdentifier) { error in
            if let error = error {
                print("Ошибка обновления: \(error.localizedDescription)")
            } else {
                print("Списки обновлены")
            }
        }
    }
    
    func showSettingsAlert() {
        let alert = alertFactory.showCallExtension(
            message: "Для корректной работы необходимо перейти в настройки"
        ) {
            print("Пользователь отменил переход в настройки")
        } settingsHandler: { [weak self] in
            self?.openSettings()
        }
        DispatchQueue.main.async {
            self.view?.showError(alert: alert)
        }
    }
}
