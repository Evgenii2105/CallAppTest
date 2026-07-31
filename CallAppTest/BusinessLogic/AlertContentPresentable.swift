//
//  AlertContentPresentable.swift
//  CallAppTest
//
//  Created by Евгений Фомичев on 29.07.2026.
//

import UIKit

protocol AlertActionHandler: AnyObject {
    func handleAction()
}

protocol AlertContentPresentable {
    var alert: UIViewController { get }
    var isAnimated: Bool { get }
}

protocol AlertFactoryService: AnyObject {
    func showCallExtension(
        message: String,
        cancelHandler: @escaping () -> Void,
        settingsHandler: @escaping () -> Void
    ) -> AlertContentPresentable
}

struct AlertContent: AlertContentPresentable {
    var alert: UIViewController
    var isAnimated: Bool
}

final class AlertFactoryServiceImpl: AlertFactoryService {
    
    func showCallExtension(
        message: String,
        cancelHandler: @escaping () -> Void,
        settingsHandler: @escaping () -> Void
    ) -> any AlertContentPresentable {
        let alert = UIAlertController(
            title: "Ошибка",
            message: message,
            preferredStyle: .alert
        )
        alert.addAction(
            UIAlertAction(
                title: "Отменить",
                style: .destructive,
                handler: { _ in
                    cancelHandler()
                }
            )
        )
        alert.addAction(
            UIAlertAction(
                title: "Настройки",
                style: .cancel,
                handler: { _ in
                    settingsHandler()
                }
            )
        )
        return AlertContent(alert: alert, isAnimated: true)
    }
}
