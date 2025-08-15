//
//  LoginViewController.swift
//  DodoPizzaProject
//
//  Created by Владимир Погосян on 04.04.2025.
//

import UIKit

class LoginVC: UIViewController {
    var coordinator: ICoordinator
    
    init(coordinator: ICoordinator) {
        self.coordinator = coordinator
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private var backButton: UIButton = {
        var button = UIButton()
        button.setImage(UIImage(systemName: "xmark"), for: .normal)
        button.tintColor = .orange
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    private var imageView: UIImageView = {
        var imageView = UIImageView()
        imageView.image = UIImage(named: "authImage")
        imageView.contentMode = .scaleToFill
        
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()
    private var authLabel: UILabel = {
        var label = UILabel()
        label.text = "Войдите в профиль"
        label.textColor = .black
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = UIFont.boldSystemFont(ofSize: 22)
        return label
    }()
    private var infoLabel: UILabel = {
        var label = UILabel()
        label.text = "Чтобы копить додокоины и получать персональные скидки"
        label.numberOfLines = 2
        label.textColor = .lightGray
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = UIFont.systemFont(ofSize: 15)
        return label
    }()
    
    private var numberButton: UIButton = {
        var button = UIButton()
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setTitle("Указать телефон", for: .normal)
        button.layer.cornerRadius = 20
        button.accessibilityIdentifier = "navigateToRegister"
        button.addTarget(self, action: #selector(navigatetoRegister), for: .touchUpInside)
        button.contentEdgeInsets = UIEdgeInsets(top: 10, left: UIScreen.main.bounds.width * 0.25, bottom: 10, right: UIScreen.main.bounds.width * 0.25)
        button.setTitleColor(.white, for: .normal)
        button.backgroundColor = .orange
        return button
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupViews()
        setupConstraints()
        view.backgroundColor = .white
    }
}

extension LoginVC {
    @objc func disMiss(){
        dismiss(animated: true)
    }
    func setupViews(){
        view.addSubview(backButton)
        view.addSubview(imageView)
        view.addSubview(authLabel)
        view.addSubview(infoLabel)
        view.addSubview(numberButton)
        backButton.addTarget(self, action: #selector(disMiss), for: .touchUpInside)
    }
    
    func setupConstraints(){
        NSLayoutConstraint.activate([
            backButton.topAnchor.constraint(equalTo: view.topAnchor),
            backButton.leftAnchor.constraint(equalTo: view.leftAnchor),
            backButton.widthAnchor.constraint(equalToConstant: 70),
            backButton.heightAnchor.constraint(equalToConstant: 70),
        ])
        NSLayoutConstraint.activate([
            imageView.topAnchor.constraint(equalTo: backButton.bottomAnchor),
            imageView.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor),
            imageView.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor),
            imageView.bottomAnchor.constraint(equalTo: authLabel.topAnchor, constant: -20),
            imageView.heightAnchor.constraint(equalToConstant: UIScreen.main.bounds.height * 0.55)
        ])
        NSLayoutConstraint.activate([
            authLabel.topAnchor.constraint(equalTo: imageView.bottomAnchor, constant: 20),
            authLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            authLabel.bottomAnchor.constraint(equalTo: infoLabel.topAnchor, constant: -10)
        ])
        
        NSLayoutConstraint.activate([
            infoLabel.topAnchor.constraint(equalTo: authLabel.bottomAnchor, constant: 10),
            infoLabel.leftAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leftAnchor, constant: 50),
            infoLabel.rightAnchor.constraint(equalTo: view.safeAreaLayoutGuide.rightAnchor, constant: -50),
            infoLabel.bottomAnchor.constraint(equalTo: numberButton.topAnchor, constant: -10),
        ])
        NSLayoutConstraint.activate([
            numberButton.topAnchor.constraint(equalTo: infoLabel.bottomAnchor, constant: 10),
            numberButton.centerXAnchor.constraint(equalTo: view.centerXAnchor)
        ])
        
    }
    
    
}

extension LoginVC {
    @objc func navigatetoRegister(){
        present(di.screenFactory.makePhoneNumberScreen(), animated: true)
    }
}
