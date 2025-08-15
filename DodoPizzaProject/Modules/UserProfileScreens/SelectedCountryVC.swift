//
//  Untitled.swift
//  DodoPizzaProject
//
//  Created by Владимир Погосян on 12.04.2025.
//

//
//  SelectedCountryController.swift
//  pet_project
//
//  Created by Владимир Погосян on 31.12.2024.
//
import UIKit
import Foundation

class SelectedCountryVC: UIViewController {
    var codes = CountryCodes().getCountryCodes()
    weak var coordinator: ICoordinator?
    
    
    var setTitle: ((String) -> Void)?
    
    var filtred: [Country] = []
    private let View: UIView = {
        var view = UIView()
        view.backgroundColor = .lightGray
        
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private let CountryCodeField: UITextField = {
        var textfield = ATCTextField()
        textfield.tintColor = .white
        textfield.backgroundColor = .black
        textfield.placeholder = "Поиск"
        textfield.textColor = .white
        textfield.translatesAutoresizingMaskIntoConstraints = false
        let imageView = UIImageView(image: UIImage(systemName: "magnifyingglass"))
        textfield.leftView = imageView
        textfield.leftViewMode = .always
        imageView.tintColor = .gray
        
        if let placeholder = textfield.placeholder {
            let attributes: [NSAttributedString.Key: Any] = [
                .foregroundColor: UIColor.lightGray
            ]
            textfield.attributedPlaceholder = NSAttributedString(string: placeholder, attributes: attributes)
        }
        return textfield
    }()
    lazy private var tableView: UITableView = {
        var tableView = UITableView()
        tableView.dataSource = self
        tableView.delegate = self
        tableView.separatorColor = .gray
        tableView.backgroundColor = .black
        tableView.register(CountryCodeTableViewCell.self, forCellReuseIdentifier: CountryCodeTableViewCell.identifier)
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.rowHeight = 50
        return tableView
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        filtred = codes
        setupViews()
        setupConstraints()
        textFieldFunction()
    }
    
}

extension SelectedCountryVC {
    func setupViews(){
        view.addSubview(tableView)
        view.addSubview(View)
        view.addSubview(CountryCodeField)
        View.addSubview(CountryCodeField)
    }
    
    func setupConstraints(){
        NSLayoutConstraint.activate([
            
            View.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            View.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor),
            View.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor),
            View.heightAnchor.constraint(equalToConstant: 50),
            
            CountryCodeField.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 5),
            CountryCodeField.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 5),
            CountryCodeField.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -5),
            CountryCodeField.heightAnchor.constraint(equalToConstant: 40),
            
            
            tableView.topAnchor.constraint(equalTo: View.topAnchor, constant: 50),
            tableView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor)
            
            
        ])
    }
}

extension SelectedCountryVC: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return filtred.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: CountryCodeTableViewCell.identifier, for: indexPath) as! CountryCodeTableViewCell
        let phoneCode = filtred[indexPath.row]
        cell.update(phoneCode)
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let selectProduct = filtred[indexPath.row]
        setTitle?(selectProduct.code)
        dismiss(animated: true, completion: nil)
    }
    func scrollViewWillBeginDragging(_ scrollView: UIScrollView) {
        view.endEditing(true)
    }
    func textFieldFunction(){
        CountryCodeField.addTarget(self, action: #selector(filtredCodes), for: .editingChanged)
    }
    @objc func filtredCodes(){
        guard let searchText = CountryCodeField.text else { return }
        print(searchText)
        if searchText.isEmpty {
            filtred = codes
        } else {
            filtred = codes.filter{ $0.name.lowercased().contains(searchText.lowercased())}
        }
        tableView.reloadData()
    }
}



