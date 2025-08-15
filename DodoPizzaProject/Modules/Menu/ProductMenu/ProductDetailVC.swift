//
//  ProductMenu.swift
//  DodoPizzaProject
//
//  Created by Владимир Погосян on 25.03.2025.
//
import UIKit

class ProductDetailVC: UIViewController {
    weak var coordinator: ICoordinator?
    let animation = Animations()
    var model: Product?
    private let cartManager: ICartManager
    
    init(cartManager: ICartManager){
        self.cartManager = cartManager
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private let pizzaSizes = ["25 см", "30 см", "35 см"]
    private var currentIndex: Int = 0
    var addToCart: ((Product) -> Void)?
    
    private var cartButton: UIButton = {
        var button = UIButton()
        return button
    }()
    
    private let stackView: UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .horizontal
        stackView.distribution = .fillEqually
        stackView.backgroundColor = UIColor.black.withAlphaComponent(0.4)
        stackView.layer.cornerRadius = 25
        stackView.spacing = 0
        stackView.translatesAutoresizingMaskIntoConstraints = false
        return stackView
    }()
    
    
    private let indicatorView: UIView = {
        let view = UIView()
        view.backgroundColor = UIColor.white.withAlphaComponent(0.7)
        view.layer.cornerRadius = 25
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private var buttonImage: UIImageView = {
        var image = UIImageView(image: UIImage(systemName: "xmark"))
        image.tintColor = .orange
        image.translatesAutoresizingMaskIntoConstraints = false
        return image
    }()
    private var backButton: UIButton = {
        var button = UIButton()
        button.translatesAutoresizingMaskIntoConstraints = false
        button.addTarget(self, action: #selector(goback), for: .touchUpInside)
        button.imageView?.contentMode = .scaleAspectFit
        
        button.tintColor = .black
        return button
    }()
    
    
    
    private var imageView: UIImageView = {
        var imageView = UIImageView()
        let width = UIScreen.main.bounds.width
        imageView.heightAnchor.constraint(equalToConstant: width * 0.8).isActive = true
        imageView.widthAnchor.constraint(equalToConstant: width * 0.8).isActive = true
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()
    
    private var nameLabel: UILabel = {
        var label = UILabel()
        label.textColor = .black
        label.numberOfLines = 2
        label.textAlignment = .center
        label.font = UIFont.boldSystemFont(ofSize: 30)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private var addtoCartButton: UIButton = {
        var button = UIButton()
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setTitle("+ 800 р", for: .normal)
        button.layer.cornerRadius = 20
        
        button.contentEdgeInsets = UIEdgeInsets(top: 10, left: UIScreen.main.bounds.width * 0.1, bottom: 10, right: UIScreen.main.bounds.width * 0.1)
        button.addTarget(self, action: #selector(addCart), for: .touchUpInside)
        button.setTitleColor(.white, for: .normal)
        button.backgroundColor = .orange
        return button
    }()
    
    private var detailLabel: UILabel = {
        var label = UILabel()
        label.textColor = .lightGray
        label.numberOfLines = 0
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = UIFont.systemFont(ofSize: 15)
        return label
    }()
    override func viewDidLoad() {
        super.viewDidLoad()
        currentIndex = 0
        update()
        setupViews()
        setupConstraints()
        updateButtonColors()
        isPizza()
        // Начальная позиция индикатора
        updateIndicatorPosition(animated: false)
        
        
    }
}

extension ProductDetailVC {
    func setupViews(){
        view.backgroundColor = .white
        view.addSubview(imageView)
        backButton.addSubview(buttonImage)
        view.addSubview(backButton)
        view.addSubview(nameLabel)
        view.addSubview(detailLabel)
        
        for size in pizzaSizes {
            let button = createButton(with: size)
            stackView.addArrangedSubview(button)
        }
        
        view.addSubview(stackView)
        view.addSubview(indicatorView)
        view.addSubview(addtoCartButton)
    }
    func setupConstraints(){
        NSLayoutConstraint.activate([
            backButton.leftAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leftAnchor, constant: 10),
            backButton.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 10),
            backButton.widthAnchor.constraint(equalToConstant: 40),
            backButton.heightAnchor.constraint(equalToConstant: 40),
        ])
        
        NSLayoutConstraint.activate([
            buttonImage.topAnchor.constraint(equalTo: backButton.topAnchor),
            buttonImage.leftAnchor.constraint(equalTo: backButton.leftAnchor),
            buttonImage.rightAnchor.constraint(equalTo: backButton.rightAnchor),
            buttonImage.bottomAnchor.constraint(equalTo: backButton.bottomAnchor),
        ])
        
        NSLayoutConstraint.activate([
            nameLabel.topAnchor.constraint(equalTo: imageView.bottomAnchor, constant: 15),
            nameLabel.leftAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leftAnchor, constant: 50),
            nameLabel.rightAnchor.constraint(equalTo: view.safeAreaLayoutGuide.rightAnchor, constant: -50),
        ])
        
        NSLayoutConstraint.activate([
            imageView.topAnchor.constraint(equalTo: backButton.bottomAnchor, constant: 20),
            imageView.centerXAnchor.constraint(equalTo: view.safeAreaLayoutGuide.centerXAnchor),
        ])
        
        NSLayoutConstraint.activate([
            detailLabel.topAnchor.constraint(equalTo: nameLabel.bottomAnchor, constant: 10),
            detailLabel.leftAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leftAnchor, constant: 50),
            detailLabel.rightAnchor.constraint(equalTo: view.safeAreaLayoutGuide.rightAnchor, constant: -50),
        ])
        NSLayoutConstraint.activate([
            // Ограничения для stackView
            stackView.topAnchor.constraint(equalTo: detailLabel.bottomAnchor, constant: 20),
            stackView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            stackView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 65),
            stackView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -65),
            stackView.heightAnchor.constraint(equalToConstant: 50),
            // Ограничения для индикатора
            indicatorView.heightAnchor.constraint(equalTo: stackView.heightAnchor), // Высота равна высоте stackView
            indicatorView.topAnchor.constraint(equalTo: stackView.topAnchor), // Верх совпадает с верхом stackView
            indicatorView.leadingAnchor.constraint(equalTo: stackView.leadingAnchor), // Начальная позиция слева
            indicatorView.bottomAnchor.constraint(equalTo: stackView.bottomAnchor),
            
            addtoCartButton.heightAnchor.constraint(equalTo: stackView.heightAnchor),
            addtoCartButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 65),
            addtoCartButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -65),
        ])
    }
    func update(){
        guard let model = model else {
            return
        }
        imageView.image = UIImage(named: model.image)
        nameLabel.text = model.name
        detailLabel.text = model.detail
        addtoCartButton.setTitle("+ \(model.price) ₽", for: .normal)
    }
    func sendModel(_ product: Product) {
        model = product
    }
    
    @objc func goback(){
        dismiss(animated: true, completion: nil)
    }
}


extension ProductDetailVC {
    private func createButton(with title: String) -> UIButton {
        let button = UIButton(type: .system)
        button.setTitle(title, for: .normal)
        
        
        button.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .medium)
        button.addTarget(self, action: #selector(sizeButtonTapped(_:)), for: .touchUpInside)
        button.setTitleColor(.white, for: .normal)
        button.tag = pizzaSizes.firstIndex(of: title) ?? 0
        return button
    }
    
    // Обработка нажатия на кнопку
    @objc private func sizeButtonTapped(_ sender: UIButton) {
        guard sender.tag != currentIndex else { return }
        // Обновляем текущий индекс
        currentIndex = sender.tag
        // Анимируем перемещение индикатора
        updateIndicatorPosition(animated: true)
        updateButtonColors()
    }
    
    // Обновление позиции индикатора
    private func updateIndicatorPosition(animated: Bool) {
        guard stackView.arrangedSubviews.count > 0 else { return }
        
        // Получаем реальные фреймы кнопок из stackView
        let buttons = stackView.arrangedSubviews.compactMap { $0 as? UIButton }
        guard currentIndex < buttons.count else { return }
        let currButton = buttons[currentIndex]
        currButton.setTitleColor(UIColor.black, for: .normal)
        // Фрейм выбранной кнопки
        let selectedButtonFrame = currButton.frame
        // Рассчитываем новую позицию индикатора
        let newOffsetX = selectedButtonFrame.origin.x + 65
        
        // Устанавливаем ширину индикатора равной ширине кнопки
        indicatorView.frame.size.width = selectedButtonFrame.width
        
        if animated {
            UIView.animate(withDuration: 0.3) {
                self.indicatorView.frame.origin.x = newOffsetX
            }
        } else {
            indicatorView.frame.origin.x = newOffsetX
        }
    }
    private func updateButtonColors() {
        for subview in stackView.arrangedSubviews {
            if let button = subview as? UIButton {
                button.setTitleColor(button.tag == currentIndex ? .orange : .white, for: .normal)
            }
        }
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        updateIndicatorPosition(animated: false)
    }
}

extension ProductDetailVC {
    func isPizza(){
        guard let model = model else { return }
        stackView.isHidden = model.type == "pizza" ? false : true
        indicatorView.isHidden = model.type == "pizza" ? false : true
        
        guard stackView.isHidden && indicatorView.isHidden else {
            addtoCartButton.topAnchor.constraint(equalTo: stackView.bottomAnchor, constant: 20).isActive = true
            addtoCartButton.centerXAnchor.constraint(equalTo: view.centerXAnchor).isActive = true
            return
        }
        addtoCartButton.topAnchor.constraint(equalTo: detailLabel.bottomAnchor, constant: 20).isActive = true
        addtoCartButton.centerXAnchor.constraint(equalTo: view.centerXAnchor).isActive = true
    }
    
    @objc private func addCart(){
        animation.animationForButtons(addtoCartButton)
        guard let model = model else { return }
        var product = model
        switch product.type {
        case "pizza":
            product.size = pizzaSizes[currentIndex]
            cartManager.addProduct(product)
            print(product)
        default:
            cartManager.addProduct(model)
        }
        dismiss(animated: true)
    }
}
