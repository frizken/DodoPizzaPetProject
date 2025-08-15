//
//  CategoryCell.swift
//  DodoPizzaProject
//
//  Created by Владимир Погосян on 22.03.2025.
//
import UIKit

class PopularCollectionViewCell: UITableViewCell {
    static let identifier = "PopularCollectionViewCell"
    weak var coordinator: AppCoordinator?
    let animation = Animations()

    var onProductSelect: ((Product) -> Void)?
    
    var popularProducts: [Product] = [] {
        didSet {
            collectionView.reloadData()
        }
    }
    var model: Product?
    
    
    
    
    lazy var collectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.minimumLineSpacing = 10
        layout.sectionInset = UIEdgeInsets(top: 0, left: 10, bottom: 0, right: 10)
        layout.estimatedItemSize = UICollectionViewFlowLayout.automaticSize
        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
        collectionView.collectionViewLayout = layout
        collectionView.backgroundColor = .clear
        let maxSize = CGSize(width: CGFloat.greatestFiniteMagnitude, height: 200)
        let size = collectionView.systemLayoutSizeFitting(maxSize, withHorizontalFittingPriority: .fittingSizeLevel, verticalFittingPriority: .required)
        collectionView.frame = CGRect(origin: .zero, size: size)
        collectionView.showsHorizontalScrollIndicator = false
        collectionView.dataSource = self
        collectionView.delegate = self
        collectionView.register(PopularProductsCell.self, forCellWithReuseIdentifier: PopularProductsCell.identifier)
        return collectionView
    }()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupViews()
        setupConstraints()
        //getProducts()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
}

extension PopularCollectionViewCell {
    func setupViews() {
        contentView.addSubview(collectionView)
    }
    
    func setupConstraints() {
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            collectionView.topAnchor.constraint(equalTo: contentView.topAnchor),
            collectionView.leftAnchor.constraint(equalTo: contentView.leftAnchor),
            collectionView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
            collectionView.rightAnchor.constraint(equalTo: contentView.rightAnchor),
            collectionView.heightAnchor.constraint(equalToConstant: 100)
        ])
    }
}

extension PopularCollectionViewCell: UICollectionViewDelegate, UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return popularProducts.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: PopularProductsCell.identifier, for: indexPath) as! PopularProductsCell
        let category = popularProducts[indexPath.row]
        cell.update(category)
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        model = popularProducts[indexPath.row]
        guard let model else { return }
        animation.animationForButtons(collectionView.cellForItem(at: indexPath)!)
        onProductSelect?(popularProducts[indexPath.row])
    }
}


extension PopularCollectionViewCell {
    func update(product: [Product]) {
        DispatchQueue.main.async {
            self.popularProducts = product
        }
    }
}
