//
//  Ingridients.swift
//  DodoPizzaProject
//
//  Created by Владимир Погосян on 18.03.2025.
//
import UIKit

class ProductIngredientsVC: UIViewController {
    weak var coordinator: ICoordinator?
    lazy var collectionView: UICollectionView = {
        let itemsCount: CGFloat = 3
        let padding: CGFloat = 20
        let paddingCount: CGFloat = itemsCount + 1
        
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .vertical
        layout.minimumLineSpacing = padding
        layout.minimumInteritemSpacing = padding
        let paddingSize = paddingCount * padding
        layout.sectionInset = UIEdgeInsets(top: padding, left: padding, bottom: padding, right: padding)
        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
        
        let totalSpacing = (itemsCount - 1) * layout.minimumInteritemSpacing + layout.sectionInset.left + layout.sectionInset.right
        
        let cellWidth = (UIScreen.main.bounds.width - totalSpacing) / itemsCount
        
        layout.estimatedItemSize = UICollectionViewFlowLayout.automaticSize
        
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        
        collectionView.backgroundColor = .orange
        
        collectionView.delegate = self
        collectionView.dataSource = self
        collectionView.register(ProductDetailCell.self, forCellWithReuseIdentifier: ProductDetailCell.reuseId)
        return collectionView
    }()
    
    override func viewDidLoad() {
        setupViews()
        setupConstraints()
        super.viewDidLoad()
    }
}


extension ProductIngredientsVC {
    func setupViews(){
        view.addSubview(collectionView)
    }
    
    func setupConstraints(){
        NSLayoutConstraint.activate([
            collectionView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            collectionView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
            collectionView.leftAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leftAnchor),
            collectionView.rightAnchor.constraint(equalTo: view.safeAreaLayoutGuide.rightAnchor),
        ])
    }
}

extension ProductIngredientsVC: UICollectionViewDelegate {
    
}

extension ProductIngredientsVC: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return 5
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: ProductDetailCell.reuseId, for: indexPath)
        cell.backgroundColor = .yellow
        return cell
    }
}

