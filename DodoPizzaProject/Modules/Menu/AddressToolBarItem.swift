import UIKit

class AddressToolBarItem: UIView {
    var onTap: (() -> Void)?

    
    private var button: UIButton = {
        let button = UIButton()
        button.translatesAutoresizingMaskIntoConstraints = false
        button.addTarget(self, action: #selector(handleTap), for: .touchUpInside)
        return button
    }()
    
    private lazy var stackView: UIStackView = {
        let stack = UIStackView()
        stack.translatesAutoresizingMaskIntoConstraints = false
        stack.axis = .horizontal
        stack.spacing = 8 
        stack.alignment = .center
        stack.isUserInteractionEnabled = false
        stack.distribution = .fill
        return stack
    }()
    
    var circleImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.image = UIImage(named: "delivery")
        imageView.backgroundColor = .white
        imageView.layer.cornerRadius = 15
        imageView.isUserInteractionEnabled = false
        imageView.tintColor = .orange
        imageView.contentMode = .scaleAspectFit
        return imageView
    }()
    
    var addressLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 15, weight: .medium)
        label.textColor = .black
        label.text = "Укажите адрес доставки"
        label.translatesAutoresizingMaskIntoConstraints = false
        label.numberOfLines = 1
        label.lineBreakMode = .byTruncatingTail
        return label
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupViews()
        setupConstraints()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

extension AddressToolBarItem {
    private func setupViews() {
        addSubview(button)
        stackView.addArrangedSubview(circleImageView)
        stackView.addArrangedSubview(addressLabel)
        button.addSubview(stackView)
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            // Настройка кнопки
            button.leadingAnchor.constraint(equalTo: leadingAnchor),
            button.trailingAnchor.constraint(equalTo: trailingAnchor),
            button.topAnchor.constraint(equalTo: topAnchor),
            button.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -10)
        ])
        
        // Настройка stackView внутри кнопки
        NSLayoutConstraint.activate([
            stackView.topAnchor.constraint(equalTo: button.topAnchor),
            stackView.leadingAnchor.constraint(equalTo: button.leadingAnchor),
            stackView.trailingAnchor.constraint(equalTo: button.trailingAnchor),
            stackView.bottomAnchor.constraint(equalTo: button.bottomAnchor)
        ])
        
        // Настройка изображения
        NSLayoutConstraint.activate([
            circleImageView.heightAnchor.constraint(equalToConstant: 30),
            circleImageView.widthAnchor.constraint(equalToConstant: 30)
        ])
    }
    
    @objc private func handleTap() {
        onTap?()
    }
    
    func update(_ string: String) {
        addressLabel.text = string
    }
}
