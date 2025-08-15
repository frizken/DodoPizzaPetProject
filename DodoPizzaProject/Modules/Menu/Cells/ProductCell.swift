import UIKit

final class ProductCell: UITableViewCell {
    static let identifier = "ProductCell"
    
    private let containerView = View(type: .products)
    
    private var stackView: UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .vertical
        stackView.spacing = 8 // Увеличил spacing для лучшей читаемости
        stackView.alignment = .leading
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.directionalLayoutMargins = NSDirectionalEdgeInsets(top: 12, leading: 12, bottom: 12, trailing: 12)
        stackView.isLayoutMarginsRelativeArrangement = true
        return stackView
    }()
    
    private var nameLabel: UILabel = {
        let label = Label(type: .name)
        label.numberOfLines = 2 // Позволяем тексту переноситься на 2 строки
        label.adjustsFontSizeToFitWidth = false // Отключаем автоскалирование шрифта
        label.lineBreakMode = .byTruncatingTail
        return label
    }()
    
    private let detailLabel: UILabel = {
        let label = Label(type: .description)
        label.numberOfLines = 3 // Позволяем до 3 строк для описания
        label.lineBreakMode = .byTruncatingTail
        return label
    }()
    
    private var priceButton: UIButton = {
        let button = UIButton()
        button.layer.cornerRadius = 16 // Уменьшил радиус для аккуратного вида
        button.backgroundColor = .orange.withAlphaComponent(0.1)
        button.setTitleColor(.brown, for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 14, weight: .medium)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.contentEdgeInsets = UIEdgeInsets(top: 8, left: 12, bottom: 8, right: 12)
        return button
    }()
    
    private var productImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true // Обрезаем изображение, чтобы не выходило за границы
        imageView.layer.cornerRadius = 8 // Скругленные углы для изображения
        return imageView
    }()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupViews()
        setupConstraints()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupViews()
        setupConstraints()
    }
}

extension ProductCell {
    func update(_ product: Product) {
        nameLabel.text = product.name
        detailLabel.text = product.detail
        priceButton.setTitle("\(product.price) ₽", for: .normal) // Исправил "р" на "₽" для валюты
        productImageView.image = UIImage(named: product.image)
    }
    
    func setupViews() {
        contentView.backgroundColor = .white // Устанавливаем фон только один раз
        selectionStyle = .none // Отключаем выделение ячейки
        containerView.applyShadow(cornerRadius: 12) // Добавляем тень и скругленные углы
        containerView.backgroundColor = .white // Убедимся, что containerView имеет фон
        
        contentView.addSubview(containerView)
        stackView.addArrangedSubview(nameLabel)
        stackView.addArrangedSubview(detailLabel)
        stackView.addArrangedSubview(priceButton)
        containerView.addSubview(productImageView)
        containerView.addSubview(stackView)
    }
    
    private func setupConstraints() {
        let imageSize = UIScreen.main.bounds.width * 0.3 // Уменьшил размер изображения для баланса
        
        NSLayoutConstraint.activate([
            containerView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
            containerView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -8),
            containerView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            containerView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16)
        ])
        
        // Ограничения для productImageView
        NSLayoutConstraint.activate([
            productImageView.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 12),
            productImageView.topAnchor.constraint(equalTo: containerView.topAnchor, constant: 12),
            productImageView.widthAnchor.constraint(equalToConstant: imageSize),
            productImageView.heightAnchor.constraint(equalToConstant: imageSize),
            productImageView.bottomAnchor.constraint(lessThanOrEqualTo: containerView.bottomAnchor, constant: -12)
        ])
        
        // Ограничения для stackView
        NSLayoutConstraint.activate([
            stackView.leadingAnchor.constraint(equalTo: productImageView.trailingAnchor, constant: 12),
            stackView.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -12),
            stackView.topAnchor.constraint(equalTo: containerView.topAnchor, constant: 12),
            stackView.bottomAnchor.constraint(lessThanOrEqualTo: containerView.bottomAnchor, constant: -12)
        ])
    }
}

extension UIView {
    func applyShadow(cornerRadius: CGFloat) {
        layer.cornerRadius = cornerRadius
        layer.masksToBounds = false
        layer.shadowRadius = 4.0
        layer.shadowOpacity = 0.3
        layer.shadowColor = UIColor.gray.cgColor
        layer.shadowOffset = CGSize(width: 0, height: 2) // Сдвиг тени вниз для естественного вида
    }
}
