//
//  PhoneNumberSetViewController.swift
//  DodoPizzaProject
//
//  Created by Владимир Погосян on 12.04.2025.
//

import UIKit

class PhoneNumberVC: UIViewController {
    let selectedCountryVC = SelectedCountryVC()
    var coordinator: ICoordinator
    
    init(coordinator: ICoordinator){
        self.coordinator = coordinator
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private var dismissButton: UIButton = {
        var button = UIButton()
        button.setImage(UIImage(systemName: "xmark"), for: .normal)
        button.tintColor = .orange
        button.addTarget(self, action: #selector(navigateBack), for: .touchUpInside)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    
    private var phoneLabel: UILabel = {
        var label = UILabel()
        label.text = "Укажите телефон, чтобы войти в профиль"
        label.numberOfLines = 2
        
        label.textAlignment = .center
        label.font = UIFont.systemFont(ofSize: 20, weight: .medium)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    lazy private var selectedNumber: UIButton = {
        let button = UIButton(type: .system)
        button.tintColor = .black
        button.setImage(UIImage(systemName: "chevron.down"), for: .normal)
        button.semanticContentAttribute = .forceRightToLeft
        button.frame = CGRect(x: 0, y: 0, width: 80, height: 40)
        button.setTitle("+7", for: .normal)
        button.accessibilityIdentifier = "selectedNumber"
        selectedCountryVC.setTitle = { [weak self] code in
            guard let self = self else { return }
            print(code)
            self.selectedNumber.setTitle(code, for: .normal)
        }
        button.addTarget(self, action: #selector(navigateToNumberCodes), for: .touchUpInside)
        button.titleLabel?.textAlignment = .center
        button.titleLabel?.font = UIFont.systemFont(ofSize: 20, weight: .bold)
        return button
    }()
    
    private var buttonContainer: UIView = {
        let containerView = UIView(frame: CGRect(x: 0, y: 0, width: 80, height: 40))
        containerView.translatesAutoresizingMaskIntoConstraints = false
        containerView.contentMode = .center
        return containerView
    }()
    
    private var phoneField: UITextField = {
        var textField = UITextField()
        textField.placeholder = "Номер телефона"
        textField.backgroundColor = .systemGray6
        textField.borderStyle = .roundedRect
        textField.layer.cornerRadius = 18
        textField.text = "9999290979"
        textField.accessibilityIdentifier = "phoneField"
        textField.translatesAutoresizingMaskIntoConstraints = false
        textField.leftViewMode = .always
        return textField
    }()
    
    private var continueButton: UIButton = {
        var button = UIButton()
        button.backgroundColor = .orange
        button.setTitle("Продолжить", for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.layer.cornerRadius = 20
        button.addTarget(self, action: #selector(nextScreen), for: .touchUpInside)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        setupViews()
        setupConstraints()
        subscribeToKeyboardNotifications()
    }
    deinit {
        unsubscribeFromKeyboardNotifications()
    }
}

extension PhoneNumberVC {
    func setupViews() {
        view.addSubview(phoneField)
        view.addSubview(dismissButton)
        view.addSubview(phoneLabel)
        view.addSubview(continueButton)
        phoneField.leftView = buttonContainer
        phoneField.leftViewMode = .always
        buttonContainer.addSubview(selectedNumber)
    }
    
    func setupConstraints() {
        
        NSLayoutConstraint.activate([
            dismissButton.topAnchor.constraint(equalTo: view.topAnchor),
            dismissButton.leftAnchor.constraint(equalTo: view.leftAnchor),
            dismissButton.widthAnchor.constraint(equalToConstant: 70),
            dismissButton.heightAnchor.constraint(equalToConstant: 70),
        ])
        NSLayoutConstraint.activate([
            phoneLabel.topAnchor.constraint(equalTo: dismissButton.bottomAnchor, constant: 40),
            phoneLabel.leftAnchor.constraint(equalTo: view.leftAnchor, constant: 40),
            phoneLabel.rightAnchor.constraint(equalTo: view.rightAnchor, constant: -40),
        ])
        
        NSLayoutConstraint.activate([
            phoneField.topAnchor.constraint(equalTo: phoneLabel.bottomAnchor, constant: 20),
            phoneField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            phoneField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            phoneField.heightAnchor.constraint(equalToConstant: 60)
        ])
        
        NSLayoutConstraint.activate([
            continueButton.leftAnchor.constraint(equalTo: view.leftAnchor, constant: 10),
            continueButton.rightAnchor.constraint(equalTo: view.rightAnchor, constant: -10),
            continueButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -10),
            continueButton.heightAnchor.constraint(equalToConstant: 50)
        ])
        
    }
    
}

extension PhoneNumberVC {
    @objc func navigateToNumberCodes(){
        present(di.screenFactory.makeSelectedCountryScreen(), animated: true)
        
    }
    
    @objc func navigateBack(){
        dismiss(animated: true)
    }

    private func showAlert(message: String) {
        let alert = UIAlertController(title: "Ошибка", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}

extension PhoneNumberVC {
    @objc private func nextScreen() {
        guard let code = selectedNumber.titleLabel?.text, let number = phoneField.text, !number.isEmpty else {
            showAlert(message: "Введите номер телефона")
            return
        }
        
        
        let cleanedNumber = number.replacingOccurrences(of: "[^0-9]", with: "", options: .regularExpression)
        let phoneNumber = "\(code)\(cleanedNumber)".trimmingCharacters(in: .whitespacesAndNewlines)
        
        guard phoneNumber.hasPrefix("+"), phoneNumber.count >= 10 else {
            showAlert(message: "Неверный формат номера телефона")
            return
        }
        
        print("Номер телефона: \(phoneNumber)")
        
    }
    
}

extension PhoneNumberVC {
    func subscribeToKeyboardNotifications() {
        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillShow), name: UIResponder.keyboardWillShowNotification, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillHide), name: UIResponder.keyboardWillHideNotification, object: nil)
    }
    
    func unsubscribeFromKeyboardNotifications() {
        NotificationCenter.default.removeObserver(self, name: UIResponder.keyboardWillShowNotification, object: nil)
        NotificationCenter.default.removeObserver(self, name: UIResponder.keyboardWillHideNotification, object: nil)
    }
}

extension PhoneNumberVC {
    @objc func keyboardWillShow(notification: Notification) {
        guard let userInfo = notification.userInfo,
              let keyboardFrame = userInfo[UIResponder.keyboardFrameEndUserInfoKey] as? CGRect else { return }
        let keyboardHeight = keyboardFrame.height
        UIView.animate(withDuration: 0.3) {
            self.continueButton.transform = CGAffineTransform(translationX: 0, y: -keyboardHeight + 20)
        }
    }
    @objc func keyboardWillHide(notification: Notification) {
        UIView.animate(withDuration: 0.3) {
            self.continueButton.transform = .identity
        }
    }
}
