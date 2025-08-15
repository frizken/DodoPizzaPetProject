import UIKit

class ProfileToolBarItem: UIView {
    var onTap: (() -> Void)?
    
    private var container: UIView = {
        var view = UIView()
        view.layer.cornerRadius = 17
        view.backgroundColor = .systemGray5
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private var button: UIButton = {
        let button = UIButton()
        button.contentMode = .scaleAspectFit
        button.clipsToBounds = true
        button.layer.cornerRadius = 17
        button.tintColor = .lightGray
        button.backgroundColor = .clear
        button.translatesAutoresizingMaskIntoConstraints = false
        button.accessibilityIdentifier = "navigateToProfile" // Добавляем accessibilityIdentifier
        button.isAccessibilityElement = true // Убедимся, что элемент доступен для XCUITest
        return button
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupViews()
        setupContraints()
        setUpImage(nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

extension ProfileToolBarItem {
    private func setupViews() {
        addSubview(container)
        container.addSubview(button)
        button.addTarget(self, action: #selector(handleTap), for: .touchUpInside)
    }
    
    private func setupContraints() {
        NSLayoutConstraint.activate([
            container.topAnchor.constraint(equalTo: topAnchor),
            container.rightAnchor.constraint(equalTo: rightAnchor, constant: -5),
            container.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -5),
            container.widthAnchor.constraint(equalToConstant: 40),
            container.heightAnchor.constraint(equalToConstant: 40),
        ])
        NSLayoutConstraint.activate([
            button.topAnchor.constraint(equalTo: container.topAnchor),
            button.leftAnchor.constraint(equalTo: container.leftAnchor),
            button.rightAnchor.constraint(equalTo: container.rightAnchor),
            button.bottomAnchor.constraint(equalTo: container.bottomAnchor),
        ])
    }
    
    func setUpImage(_ model: Product?) {
        guard let model = model else {
            button.setImage(UIImage(systemName: "person.fill"), for: .normal)
            return
        }
        button.tintColor = .clear
        button.setImage(UIImage(named: model.image), for: .normal)
    }
    
    @objc private func handleTap() {
        print("Image tapped!")
        onTap?()
    }
}
