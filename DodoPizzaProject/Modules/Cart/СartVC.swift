import UIKit

class CartVC: UIViewController {
    private let cartManager: ICartManager
    private var products: [Product: Int]
    weak var coordinator: ICoordinator?
    
    init(cartManager: ICartManager, products: [Product: Int]){
        self.cartManager = cartManager
        self.products = products
        
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private var topUIView = View(type: .backView)
    private var contentView = View(type: .contentView)
    private var cartLabel = Label(type: .name)
    private var botView = View(type: .backView)
    
    
    
    private var closeButton: UIButton = {
        var button = UIButton()
        button.setTitle("Закрыть", for: .normal)
        button.backgroundColor = .systemGray6
        button.titleLabel?.font = UIFont.systemFont(ofSize: 17, weight: .medium)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.addTarget(self, action: #selector(dissmiss), for: .touchUpInside)
        button.setTitleColor(.orange, for: .normal)
        return button
    }()
    
    private var clearCartButton: UIButton = {
        let button = UIButton()
        button.setTitle("Очистить корзину", for: .normal)
        button.backgroundColor = .systemGray6
        button.tintColor = .red
        button.titleLabel?.font = UIFont.systemFont(ofSize: 17, weight: .medium)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.addTarget(self, action: #selector(clearAndDismiss), for: .touchUpInside)
        button.setTitleColor(.orange, for: .normal)
        return button
    }()
    private var scrollView: UIScrollView = {
        var scrollview = UIScrollView()
        scrollview.translatesAutoresizingMaskIntoConstraints = false
        return scrollview
    }()
    
    
    lazy var tableView: UITableView = {
        let tableView = UITableView(frame: .zero, style: .plain)
        
        tableView.tintColor = .blue
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.delegate = self
        tableView.dataSource = self
        
        tableView.separatorStyle = .singleLine
        tableView.separatorColor = .black
        tableView.rowHeight = 120
        tableView.register(CartCell.self, forCellReuseIdentifier: CartCell.identifier)
        return tableView
    }()
    
    private var submitButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitleColor(.white, for: .normal)
        button.backgroundColor = .orange
        button.titleLabel?.font = UIFont.boldSystemFont(ofSize: 17)
        button.layer.cornerRadius = 15
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    override func viewDidLoad() {
        super.viewDidLoad()
        setupViews()
        setupConstraints()
        tableView.reloadData()
        
    }
    
    func setupViews() {
        view.addSubview(topUIView)
        topUIView.addSubview(closeButton)
        topUIView.addSubview(clearCartButton)
        view.addSubview(scrollView)
        scrollView.addSubview(contentView)
        contentView.addSubview(cartLabel)
        contentView.addSubview(tableView)
        view.addSubview(botView)
        botView.addSubview(submitButton)
        
        view.backgroundColor = .white
        submitButton.setTitle("Оформить заказ на \(cartManager.getCost()) Р", for: .normal)
        cartLabel.text = "\(products.keys.count) товара на \(cartManager.getCost())"
    }
    
    func setupConstraints() {
        NSLayoutConstraint.activate([
            topUIView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            topUIView.leftAnchor.constraint(equalTo: view.leftAnchor),
            topUIView.rightAnchor.constraint(equalTo: view.rightAnchor),
            topUIView.heightAnchor.constraint(equalToConstant: 50)
        ])
        
        NSLayoutConstraint.activate([
            closeButton.centerYAnchor.constraint(equalTo: topUIView.centerYAnchor),
            closeButton.leftAnchor.constraint(equalTo: topUIView.leftAnchor, constant: 20),
        ])
        
        NSLayoutConstraint.activate([
            clearCartButton.centerYAnchor.constraint(equalTo: topUIView.centerYAnchor),
            clearCartButton.rightAnchor.constraint(equalTo: topUIView.rightAnchor, constant: -20),
        ])
        
        
        NSLayoutConstraint.activate([
            cartLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 20),
            cartLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            cartLabel.bottomAnchor.constraint(equalTo: tableView.topAnchor, constant: -20),
            cartLabel.heightAnchor.constraint(equalToConstant: 20)
        ])
        
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: cartLabel.bottomAnchor, constant: 20),
            tableView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -10),
            tableView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -20),
            
        ])
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: topUIView.bottomAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor)
        ])
        
        NSLayoutConstraint.activate([
            contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor)
        ])
        
        
        
        NSLayoutConstraint.activate([
            submitButton.topAnchor.constraint(equalTo: contentView.bottomAnchor, constant: 20),
            submitButton.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            submitButton.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            submitButton.heightAnchor.constraint(equalToConstant: 50),
            submitButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -10)
        ])
    }
}


extension CartVC: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return products.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: CartCell.identifier, for: indexPath) as! CartCell
        cell.selectionStyle = .none
        cell.updateValue = { [weak self] in
            guard let self = self else { return }
            self.submitButton.setTitle("Оформить заказ на \(self.cartManager.getCost()) Р", for: .normal)
            self.cartLabel.text = "\(self.products.keys.count) товара на \(self.cartManager.getCost())"
        }
        
        cell.reloadData = { [weak self] model in
            guard let self = self else { return }
            
            
            let productList = Array(self.products.keys)
            guard let index = productList.firstIndex(of: model) else {
                print("Product not found in products: \(model.name)")
                return
            }
            self.products = cartManager.getCartProducts()
            
            if self.products[model] == nil {
                let indexPath = IndexPath(row: index, section: 0)
                self.tableView.beginUpdates()
                self.tableView.deleteRows(at: [indexPath], with: .automatic)
                self.tableView.endUpdates()
            }
            
            cell.updateValue?()
            
            if products.count == 0 {
                dismiss(animated: true)
            }
        }
        cell.configure(cartManager: cartManager)
        let product = Array(products.keys)[indexPath.row]
        
        let countProduct = products[product]
        guard let countProduct else { return cell }
        cell.update(product, count: countProduct)
        return cell
    }
    
    
    func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        if editingStyle == .delete {
            let product = Array(products.keys)[indexPath.row]
            products.removeValue(forKey: product)
            cartManager.removeProduct(product)
            tableView.deleteRows(at: [indexPath], with: .fade)
            if products.count == 0 {
                dissmiss()
            }
            self.submitButton.setTitle("Оформить заказ на \(self.cartManager.getCost()) Р", for: .normal)
            self.cartLabel.text = "\(self.products.keys.count) товара на \(self.cartManager.getCost())"
        }
    }
}


extension CartVC {
    @objc func dissmiss(){
        dismiss(animated: true)
    }
    
    @objc func clearAndDismiss(){
        cartManager.clearCart()
        self.products = cartManager.getCartProducts()
        products.isEmpty ? dissmiss() : nil
    }
}
