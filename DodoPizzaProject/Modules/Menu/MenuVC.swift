import UIKit
import Foundation


final class MenuVC: UIViewController {
    
    
    
    let deliveryView = AddressToolBarItem()
    let customView = ProfileToolBarItem()
    var model: Product?
    
    
    
    
    var coordinator: ICoordinator
    private let animation = Animations()
    private let productService: IProductsService
    private let cartManager: ICartManager
    
    init(cartManager: ICartManager, productService: IProductsService, coordinator: ICoordinator){
        self.cartManager = cartManager
        self.productService = productService
        self.coordinator = coordinator
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private var safeAreaView = View(type: .backView)
    
    private var navigateToCartButton: UIButton = {
        var button = UIButton()
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setTitle("800 Р", for: .normal)
        button.layer.cornerRadius = 25
        button.setImage(UIImage(systemName: "cart"), for: .normal)
        button.tintColor = .white
        button.addTarget(self, action: #selector(navigateToCartViewController), for: .touchUpInside)
        button.contentEdgeInsets = UIEdgeInsets(top: 15, left: 35, bottom: 15, right: 35)
        button.setTitleColor(.white, for: .normal)
        button.backgroundColor = .orange
        return button
    }()
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupViews()
        setupConstraints()
        Task {
            await loadPopularProducts()
        }
    }
    
    var products: [Product] = [] {
        didSet {
            tableView.reloadData()
        }
    }
    var popularProducts: [Product] = [] {
        didSet {
            tableView.reloadData()
        }
    }
    
    var banners: [Banner] = [] {
        didSet {
            tableView.reloadData()
        }
    }
    
    private lazy var toolBar: UIToolbar = {
        let toolbar = UIToolbar()
        toolbar.backgroundColor = .systemGray6
        toolbar.setShadowImage(UIImage(), forToolbarPosition: .any)
        toolbar.setBackgroundImage(UIImage(), forToolbarPosition: .any, barMetrics: .default)
        toolbar.translatesAutoresizingMaskIntoConstraints = false
        toolbar.accessibilityIdentifier = "toolbar"
        
        
        customView.onTap = { [weak self] in
            guard let self = self else { return }
            self.navigateToProfile()
        }
        
        deliveryView.onTap = { [weak self] in
            guard let self = self else { return }
            self.navigateToMapScreen()
        }
        
        let deliveryItem = UIBarButtonItem(customView: deliveryView)
        let customBarButtonItem = UIBarButtonItem(customView: customView)
        customView.sizeToFit()
        deliveryView.sizeToFit()
        toolbar.setItems([deliveryItem, customBarButtonItem], animated: false)
        return toolbar
    }()
    
    lazy var tableView: UITableView = {
        let tableView = UITableView(frame: .zero, style: .plain)
        tableView.backgroundColor = .white
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.delegate = self
        tableView.dataSource = self
        tableView.tableHeaderView = nil
        tableView.tableFooterView = nil
        tableView.separatorStyle = .none
        tableView.register(BannersCollectionViewCell.self, forCellReuseIdentifier: BannersCollectionViewCell.identifier)
        tableView.register(PopularCollectionViewCell.self, forCellReuseIdentifier: PopularCollectionViewCell.identifier)
        tableView.register(ProductCell.self, forCellReuseIdentifier: ProductCell.identifier)
        tableView.register(CategoryHeader.self, forHeaderFooterViewReuseIdentifier: CategoryHeader.identifier)
        tableView.register(CartCell.self, forCellReuseIdentifier: CartCell.identifier)
        return tableView
    }()
}



enum MenuSection: Int, CaseIterable {
    case banners = 0
    case popularProducts
    case products
}

extension MenuVC: UITableViewDataSource, UITableViewDelegate {
    func numberOfSections(in tableView: UITableView) -> Int {
        return MenuSection.allCases.count
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        guard let menuSection = MenuSection.init(rawValue: section) else { return 0 }
        switch menuSection {
        case .banners:
            return 1
        case .popularProducts:
            return 1
        case .products:
            return products.count
            
        }
    }
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        guard let menuSection = MenuSection.init(rawValue: section) else { return 0 }
        switch menuSection {
        case .banners:
            return 0
        case .popularProducts:
            return 0
        case .products:
            return 45
        }
    }
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        guard let menuSection = MenuSection.init(rawValue: section) else { return UIView() }
        if menuSection == .popularProducts || menuSection == .products {
            let header = tableView.dequeueReusableHeaderFooterView(withIdentifier: CategoryHeader.identifier) as! CategoryHeader
            if menuSection == .products {
                header.onCategorySelect = { index in
                    guard let rowIndex = self.products.firstIndex(where: { $0.type == CategoryType(rawValue: index)?.getNames() }) else {
                        return
                    }
                    
                    let indexPath = IndexPath(row: rowIndex, section: section)
                    tableView.scrollToRow(at: indexPath, at: .top, animated: true)
                }
            }
            return header
        }
        return nil
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let section = indexPath.section
        guard let menuSection = MenuSection.init(rawValue: section) else { return UITableViewCell() }
        switch menuSection {
        case .banners:
            let cell = tableView.dequeueReusableCell(withIdentifier: BannersCollectionViewCell.identifier, for: indexPath) as! BannersCollectionViewCell
            cell.update(banner: banners)
            return cell
        case .popularProducts:
            let cell = tableView.dequeueReusableCell(withIdentifier: PopularCollectionViewCell.identifier, for: indexPath) as! PopularCollectionViewCell
            cell.update(product: popularProducts)
            
            cell.onProductSelect = { [weak self] product in
                guard let self = self else { return }
                self.coordinator.showProductScreen(product)
            }
            
            return cell
        case .products:
            let cell = tableView.dequeueReusableCell(withIdentifier: ProductCell.identifier, for: indexPath) as! ProductCell
            let product = products[indexPath.row]
            cell.update(product)
            return cell
        }
    }
}

extension MenuVC {
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        guard let menuSection = MenuSection.init(rawValue: indexPath.section) else { return }
        print(menuSection)
        guard let cell = tableView.cellForRow(at: indexPath) else { return }
        animation.animationForButtons(cell)
        switch menuSection {
        case .products:
            model = products[indexPath.row]
            guard let model = model else { return }
            coordinator.showProductScreen(model)
        default: break
        }
    }
}

extension MenuVC {
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        self.navigationController?.setNavigationBarHidden(true, animated: animated)
        navigateToCartButton.isHidden = cartManager.cartProductsIsEmpty()
        navigateToCartButton.setTitle("\(cartManager.getCost()) ₽", for: .normal)
    }
    
    
    
    func updateCost() {
        DispatchQueue.main.async { [weak self] in
            guard let self = self else { return }
            self.navigateToCartButton.setTitle("Оформить заказ на \(self.cartManager.getCost()) ₽", for: .normal)
            self.tableView.reloadData()
        }
    }
}

// MARK: - Navigation
extension MenuVC {
    
    private func navigateToProfile() {
        coordinator.showLoginScreen()
    }
    
    func navigateToMapScreen() {
        let vc = di.screenFactory.makeMapScreen()
        vc.onAddresChanged = { [self] text in
            deliveryView.update(text)
        }
        coordinator.showMapScreen()
    }
    
    @objc private func navigateToCartViewController() {
        animation.animationForButtons(navigateToCartButton)
        coordinator.showCartScreen()
    }
}



private extension MenuVC {
    @MainActor
    func loadPopularProducts() async {
        await productService.loadAllData { [weak self] in
            guard let self = self else { return }
            self.popularProducts = productService.getPopularsProducts()
            self.products = productService.allProducts()
            self.banners = productService.getBanners()
        }
    }
}



extension MenuVC {
    func setupConstraints() {
        NSLayoutConstraint.activate([
            safeAreaView.topAnchor.constraint(equalTo: view.topAnchor),
            safeAreaView.leftAnchor.constraint(equalTo: view.leftAnchor),
            safeAreaView.rightAnchor.constraint(equalTo: view.rightAnchor),
            safeAreaView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor)
        ])
        NSLayoutConstraint.activate([
            toolBar.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            toolBar.leftAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leftAnchor),
            toolBar.rightAnchor.constraint(equalTo: view.safeAreaLayoutGuide.rightAnchor),
            toolBar.heightAnchor.constraint(equalToConstant: 55)
        ])
        
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: toolBar.bottomAnchor),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor)
        ])
        
        NSLayoutConstraint.activate([
            navigateToCartButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -10),
            navigateToCartButton.rightAnchor.constraint(equalTo: view.safeAreaLayoutGuide.rightAnchor, constant: -20)
        ])
    }
    
    func setupViews() {
        view.addSubview(safeAreaView)
        view.addSubview(toolBar)
        view.addSubview(tableView)
        tableView.addSubview(navigateToCartButton)
        view.backgroundColor = .white
    }
}
