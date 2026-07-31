//
//  ViewController.swift
//  CallAppTest
//
//  Created by Евгений Фомичев on 27.07.2026.
//


import UIKit

class CallBlockViewController: UIViewController {
    
    // MARK: Internal Properties
    
    enum Status {
        case on
        case off
    }
    
    var presenter: CallBlockPresenter?
    
    // MARK: Private Properties
    
    private var status: Status = .off
    
    private let container: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private let blockSwitch: UISwitch = {
        let blockSwitch = UISwitch()
        blockSwitch.translatesAutoresizingMaskIntoConstraints = false
        return blockSwitch
    }()
    
    private let titleLabel: UILabel = {
        let title = UILabel()
        title.text = "Включить блокировку"
        title.textColor = .black
        title.textAlignment = .left
        title.translatesAutoresizingMaskIntoConstraints = false
        return title
    }()
    
    // MARK: Lifecycle
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupConstraints()
        blockSwitch.addTarget(self, action: #selector(switchToggled), for: .valueChanged)
        
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(appDidBecomeActive),
            name: UIApplication.didBecomeActiveNotification,
            object: nil
        )
    }
    
    deinit {
        NotificationCenter.default.removeObserver(self)
    }
}

// MARK: - Extension CallBlockView

extension CallBlockViewController: CallBlockView {
    func switchIsOff() {
        status = .off
        blockSwitch.isOn = false
    }
    
    func showError(alert: any AlertContentPresentable) {
        navigationController?.present(alert.alert, animated: true)
    }
    
}

// MARK: - Private Extension CallBlockViewController

private extension CallBlockViewController {
    
    func setupUI() {
        view.backgroundColor = .lightGray
        view.addSubview(container)
        container.addSubview(titleLabel)
        container.addSubview(blockSwitch)
    }
    
    func setupConstraints() {
        NSLayoutConstraint.activate(
            [
                container.centerXAnchor.constraint(equalTo: view.centerXAnchor),
                container.centerYAnchor.constraint(equalTo: view.centerYAnchor),
                container.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 8),
                container.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -8),
                container.heightAnchor.constraint(equalToConstant: 50),
                
                titleLabel.centerYAnchor.constraint(equalTo: container.centerYAnchor),
                titleLabel.leadingAnchor.constraint(equalTo: container.leadingAnchor, constant: 16),
                titleLabel.trailingAnchor.constraint(equalTo: blockSwitch.leadingAnchor, constant: -22),
                
                blockSwitch.trailingAnchor.constraint(equalTo: container.trailingAnchor, constant: -16),
                blockSwitch.centerYAnchor.constraint(equalTo: container.centerYAnchor)
            ]
        )
    }
    
    @objc
    func switchToggled() {
        if blockSwitch.isOn {
            presenter?.checkExtensionStatus { [weak self] isEnabled in
                guard let self = self else { return }
                if isEnabled {
                    self.presenter?.callDirectoryManager()
                } else {
                    self.blockSwitch.isOn = false
                    self.presenter?.showSettingsAlert()
                }
            }
        } else {
            print("Блокировка выключена")
        }
    }
    
    func showMainUI() {
        container.isHidden = false
        blockSwitch.isOn = true
    }
    
    @objc
    func appDidBecomeActive() {
        presenter?.checkExtensionStatus { [weak self] isEnabled in
            if isEnabled {
                self?.blockSwitch.isOn = true
            } else {
                self?.blockSwitch.isOn = false
            }
        }
    }
}
