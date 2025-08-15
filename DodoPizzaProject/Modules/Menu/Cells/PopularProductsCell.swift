
import UIKit
final class PopularProductsCell: UICollectionViewCell {
    
    static let identifier = "PopularProductsCell"
    
    private let containerView = View(type: .products)
    private let nameLabel = Label(type: .description)
    private let priceLabel = Label(type: .price)
    
    private var stackView: UIStackView = {
        var stackView = UIStackView()
        stackView.axis = .vertical
        stackView.spacing = 5
        stackView.alignment = .leading
        stackView.clipsToBounds = true
        stackView.alignment = .leading
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.directionalLayoutMargins = NSDirectionalEdgeInsets(top: 16, leading: 8, bottom: 8, trailing: 0)
        stackView.isLayoutMarginsRelativeArrangement = true
        return stackView
    }()
    var productImageView: UIImageView = {
        var imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.image = UIImage(named: "pizza")
        imageView.contentMode = .scaleAspectFill
        let width = UIScreen.main.bounds.width
        imageView.heightAnchor.constraint(equalToConstant: 0.17 * width).isActive = true
        imageView.widthAnchor.constraint(equalToConstant: 0.17 * width).isActive = true
        return imageView
    }()
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupViews()
        setupConstraints()
    }
    
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupViews()
        setupConstraints()
    }
    
}

extension PopularProductsCell {
    func update(_ product: Product) {
        nameLabel.text = product.name
        priceLabel.text = "\(product.price.description)р"
        productImageView.image = UIImage(named: product.image)
    }
    func setupViews(){
        contentView.addSubview(containerView)
        stackView.addArrangedSubview(nameLabel)
        stackView.addArrangedSubview(priceLabel)
        containerView.addSubview(productImageView)
        containerView.addSubview(stackView)
        containerView.tintColor = .blue
    }
    
    private func setupConstraints() {
        // Ограничения для containerView
        NSLayoutConstraint.activate([
            containerView.topAnchor.constraint(equalTo: contentView.topAnchor),
            containerView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -3),
            containerView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 3),
            containerView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -3)
        ])
        
        // Ограничения для productImageView
        NSLayoutConstraint.activate([
            productImageView.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 3),
            productImageView.topAnchor.constraint(equalTo: containerView.topAnchor, constant: 3),
            productImageView.bottomAnchor.constraint(equalTo: containerView.bottomAnchor, constant: -3),
        ])
        
        // Ограничения для stackView
        NSLayoutConstraint.activate([
            stackView.leadingAnchor.constraint(equalTo: productImageView.trailingAnchor),
            stackView.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -5),
            stackView.topAnchor.constraint(equalTo: containerView.topAnchor),
            stackView.widthAnchor.constraint(equalToConstant: 70),

        ])
    }
    
}
