import UIKit

final class CartCell: UITableViewCell {
    static let identifier = "CartCell"
    
    private var cartManager: ICartManager?
    
    weak var tableView: UITableView?
    var products: [Product: Int] = [:]
    var getModel: ((Product) -> Void)?
    var updateValue: (() -> Void)?
    var model: Product = Product(name: "", detail: "", price: 0, image: "", type: "", size: "")
    var reloadData: ((Product) -> Void)?
    let menuVC = di.screenFactory.makeMenuScreen()
    
    
    
    
    private let nameLabel = Label(type: .name)
    private let priceLabel = Label(type: .price)
    private let container = View(type: .contentView)
    private var pizzaSizeLabel = Label(type: .description)
    
    private var productImage: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()
    
    
    
    private var removeProductCount: UIButton = {
        let button = UIButton()
        button.setImage(UIImage(systemName: "minus"), for: .normal)
        button.imageView?.contentMode = .scaleAspectFit
        button.addTarget(self, action: #selector(removeCount), for: .touchUpInside)
        button.imageView?.tintColor = .white
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    private var countProduct: UILabel = {
        let label = UILabel()
        label.text = "1"
        label.textColor = .white
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private var addProductCount: UIButton = {
        let button = UIButton()
        button.imageView?.tintColor = .white
        button.translatesAutoresizingMaskIntoConstraints = false
        button.addTarget(self, action: #selector(addCount), for: .touchUpInside)
        button.setImage(UIImage(systemName: "plus"), for: .normal)
        return button
    }()
    
    private var stackView: UIStackView = {
        var stackView = UIStackView()
        stackView.layer.cornerRadius = 15
        stackView.axis = .horizontal
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.spacing = 15
        stackView.distribution = .equalSpacing
        stackView.isLayoutMarginsRelativeArrangement = true
        stackView.layoutMargins = UIEdgeInsets(top: 5, left: 10, bottom: 5, right: 10)
        stackView.backgroundColor = .systemGray2
        return stackView
    }()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupViews()
        setupConstraints()
        
        
        contentView.backgroundColor = .clear
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupViews()
        setupConstraints()
        priceLabel.text = "123"
        contentView.backgroundColor = .clear
    }
}

//MARK: - Логика
extension CartCell {
    func update(_ product: Product, count: Int) {
        model = product
        productImage.image = UIImage(named: model.image)
        nameLabel.text = model.name
        priceLabel.text = "\(cartManager!.getProductPrice(model: model).description) Р"
        countProduct.text = "\(count)"
        pizzaSizeLabel.text = "\(product.size)"
    }
    
    func updateProducts() {
        self.products = (cartManager?.getCartProducts())!
    }
    
    @objc func addCount() {
        guard let cartManager = cartManager else { return }
        cartManager.addProduct(model)
        countProduct.text = cartManager.getProductCount(model: model)
        priceLabel.text = "\(cartManager.getProductPrice(model: model).description) Р"
        updateValue?()
        menuVC.updateCost()
        
    }
    
    @objc func removeCount() {
        guard let cartManager = cartManager else { return }
        let newCount = cartManager.removeProduct(model)
        updateValue?()
        menuVC.updateCost()
        priceLabel.text = "\(cartManager.getProductPrice(model: model).description) Р"
        if newCount > 0 {
            countProduct.text = "\(newCount)"
            if let tableView = tableView, let indexPath = tableView.indexPath(for: self) {
                tableView.reloadRows(at: [indexPath], with: .none)
                print(indexPath)
            }
        } else if newCount == 0 {
            reloadData?(model)
        }
    }
}




extension CartCell {
    func configure(cartManager: ICartManager) {
        self.cartManager = cartManager
    }
    
    
    private func setupViews() {
        contentView.addSubview(container)
        container.addSubview(productImage)
        container.addSubview(pizzaSizeLabel)
        container.addSubview(nameLabel)
        container.addSubview(priceLabel)
        container.addSubview(stackView)
        stackView.addArrangedSubview(removeProductCount)
        stackView.addArrangedSubview(countProduct)
        stackView.addArrangedSubview(addProductCount)
        
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            container.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 5),
            container.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 5),
            container.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -5),
            container.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -5)
        ])
        
        NSLayoutConstraint.activate([
            productImage.topAnchor.constraint(equalTo: container.topAnchor, constant: 10),
            productImage.leadingAnchor.constraint(equalTo: container.leadingAnchor, constant: 15),
            productImage.widthAnchor.constraint(equalToConstant: UIScreen.main.bounds.width * 0.2),
            productImage.heightAnchor.constraint(equalToConstant: UIScreen.main.bounds.width * 0.2),
            productImage.bottomAnchor.constraint(equalTo: priceLabel.topAnchor, constant: -10)
        ])
        
        NSLayoutConstraint.activate([
            nameLabel.topAnchor.constraint(equalTo: container.topAnchor, constant: 15),
            nameLabel.leadingAnchor.constraint(equalTo: productImage.trailingAnchor, constant: 10),
            nameLabel.trailingAnchor.constraint(equalTo: priceLabel.leadingAnchor, constant: -10)
        ])
        NSLayoutConstraint.activate([
            pizzaSizeLabel.topAnchor.constraint(equalTo: nameLabel.bottomAnchor, constant: 20),
            pizzaSizeLabel.leftAnchor.constraint(equalTo: productImage.rightAnchor, constant: 10)
        ])
        NSLayoutConstraint.activate([
            priceLabel.topAnchor.constraint(equalTo: container.topAnchor, constant: 15),
            priceLabel.centerXAnchor.constraint(equalTo: stackView.centerXAnchor)
        ])
        
        NSLayoutConstraint.activate([
            stackView.bottomAnchor.constraint(equalTo: container.bottomAnchor, constant: -5),
            stackView.rightAnchor.constraint(equalTo: container.rightAnchor, constant: -5),
            stackView.widthAnchor.constraint(equalToConstant: 100),
            stackView.heightAnchor.constraint(equalToConstant: 40)
        ])
    }
}
