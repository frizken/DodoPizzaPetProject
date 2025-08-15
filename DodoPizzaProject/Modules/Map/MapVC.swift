//
//  CartViewController.swift
//  DodoPizzaProject
//
//  Created by Владимир Погосян on 14.04.2025.
//

import UIKit
import MapKit
import CoreLocation

class MapVC: UIViewController {
    weak var coordinator: ICoordinator?
    
    let geocoder: CLGeocoder
    let locationManager: CLLocationManager
    
    init(geocoder: CLGeocoder, locationManager: CLLocationManager){
        self.geocoder = geocoder
        self.locationManager = locationManager
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
     
    var onAddresChanged: ((String) -> Void)?
    
    private var backButton: UIButton = {
        var button = UIButton()
        button.setImage(UIImage(systemName: "xmark"), for: .normal)
        button.tintColor = .orange
        button.backgroundColor = .white
        button.layer.cornerRadius = 15
        button.addTarget(self, action: #selector(dissmiss), for: .touchUpInside)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    private lazy var mapView: MKMapView = {
        let map = MKMapView()
        map.translatesAutoresizingMaskIntoConstraints = false
        map.delegate = self
        return map
    }()
    
    private func addMarker(at coordinate: CLLocationCoordinate2D, adress: [String?]) {
        mapView.removeAnnotations(mapView.annotations)
        let annotation = MKPointAnnotation()
        
        annotation.coordinate = coordinate
        
        
        mapView.addAnnotation(annotation)
    }
    
    private var showLocationButton: UIButton = {
        let button = UIButton(type: .system)
        button.setImage(UIImage(systemName: "location.fill"), for: .normal)
        button.tintColor = .white
        button.backgroundColor = .orange
        button.setTitleColor(.white, for: .normal)
        button.layer.cornerRadius = 10
        button.addTarget(self, action: #selector(showUserLocation), for: .touchUpInside)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    lazy private var addressTextField = createTextField(
        placeholder: "Город, улица и дом",
        keyboardType: .emailAddress,
        returnKeyType: .next
    )
    lazy private var podiezdTextFiekd = createTextField(
        placeholder: "Подьезд",
        keyboardType: .emailAddress,
        returnKeyType: .next
    )
    lazy private var domofonTextField = createTextField(
        placeholder: "Домофон",
        keyboardType: .emailAddress,
        returnKeyType: .next
    )
    lazy private var etazhTextField = createTextField(
        placeholder: "Этаж",
        keyboardType: .emailAddress,
        returnKeyType: .next
    )
    lazy private var roomTextField = createTextField(
        placeholder: "Квартира",
        keyboardType: .emailAddress,
        returnKeyType: .next
    )
    lazy private var commentTextField = createTextField(
        placeholder: "Коментарий для курьера",
        keyboardType: .emailAddress,
        returnKeyType: .next
    )
    
    private var continueButton: UIButton = {
        let button = UIButton()
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setTitle("Продолжить", for: .normal)
        button.addTarget(self, action: #selector(continueInfos), for: .touchUpInside)
        button.backgroundColor = .orange
        button.layer.cornerRadius = 15
        button.setTitleColor(.white, for: .normal)
        return button
    }()
    
    private var stackViewOne: UIStackView = {
        let stackView = UIStackView()
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .horizontal
        stackView.spacing = 5
        stackView.layer.cornerRadius = 30
        stackView.distribution = .fillEqually
        return stackView
    }()
    private var stackViewTwo: UIStackView = {
        let stackView = UIStackView()
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .horizontal
        stackView.spacing = 5
        stackView.layer.cornerRadius = 30
        stackView.distribution = .fillEqually
        return stackView
    }()
    
    private var InfoContainer: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = .white
        return view
    }()
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupViews()
        setupConstraints()
        setupMap()
        requestLocationAuthorization()
        subscribeToKeyboardNotifications()
        
    }
    deinit {
        unsubscribeFromKeyboardNotifications()
    }
    private func setupViews() {
        view.backgroundColor = .white
        view.addSubview(mapView)
        view.addSubview(InfoContainer)
        mapView.addSubview(backButton)
        InfoContainer.addSubview(addressTextField)
        InfoContainer.addSubview(podiezdTextFiekd)
        InfoContainer.addSubview(domofonTextField)
        stackViewOne.addArrangedSubview(podiezdTextFiekd)
        stackViewOne.addArrangedSubview(domofonTextField)
        InfoContainer.addSubview(stackViewOne)
        
        stackViewTwo.addArrangedSubview(etazhTextField)
        stackViewTwo.addArrangedSubview(roomTextField)
        InfoContainer.addSubview(stackViewTwo)
        
        InfoContainer.addSubview(commentTextField)
        mapView.addSubview(showLocationButton)
        InfoContainer.addSubview(continueButton)
    }
    
    private func setupConstraints() {
        //InfoContainer
        NSLayoutConstraint.activate([
            backButton.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 5),
            backButton.leftAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leftAnchor, constant: 20),
            backButton.heightAnchor.constraint(equalToConstant: 45),
            backButton.widthAnchor.constraint(equalToConstant: 45),
        ])
        NSLayoutConstraint.activate([
            mapView.topAnchor.constraint(equalTo: view.topAnchor),
            mapView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            mapView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            mapView.heightAnchor.constraint(equalTo: view.heightAnchor, multiplier: 0.5),
            
        ])
        NSLayoutConstraint.activate([
            InfoContainer.topAnchor.constraint(equalTo: mapView.bottomAnchor),
            InfoContainer.leftAnchor.constraint(equalTo: view.leftAnchor),
            InfoContainer.rightAnchor.constraint(equalTo: view.rightAnchor),
            InfoContainer.bottomAnchor.constraint(equalTo: view.bottomAnchor),
        ])
        
        NSLayoutConstraint.activate([
            addressTextField.topAnchor.constraint(equalTo: InfoContainer.topAnchor, constant: 20),
            addressTextField.leftAnchor.constraint(equalTo: InfoContainer.leftAnchor, constant: 10),
            addressTextField.rightAnchor.constraint(equalTo: InfoContainer.rightAnchor, constant: -10),
            addressTextField.heightAnchor.constraint(equalToConstant: 50)
        ])
        NSLayoutConstraint.activate([
            stackViewOne.topAnchor.constraint(equalTo: addressTextField.bottomAnchor, constant: 20),
            stackViewOne.leftAnchor.constraint(equalTo: InfoContainer.leftAnchor, constant: 10),
            stackViewOne.rightAnchor.constraint(equalTo: InfoContainer.rightAnchor, constant: -10),
            stackViewOne.heightAnchor.constraint(equalToConstant: 50)
        ])
        NSLayoutConstraint.activate([
            stackViewTwo.topAnchor.constraint(equalTo: stackViewOne.bottomAnchor, constant: 10),
            stackViewTwo.leftAnchor.constraint(equalTo: InfoContainer.leftAnchor, constant: 10),
            stackViewTwo.rightAnchor.constraint(equalTo: InfoContainer.rightAnchor, constant: -10),
            stackViewTwo.heightAnchor.constraint(equalToConstant: 50)
        ])
        NSLayoutConstraint.activate([
            commentTextField.topAnchor.constraint(equalTo: stackViewTwo.bottomAnchor, constant: 20),
            commentTextField.leftAnchor.constraint(equalTo: InfoContainer.leftAnchor, constant: 10),
            commentTextField.rightAnchor.constraint(equalTo: InfoContainer.rightAnchor, constant: -10),
            commentTextField.heightAnchor.constraint(equalToConstant: 50)
        ])
        NSLayoutConstraint.activate([
            showLocationButton.bottomAnchor.constraint(equalTo: mapView.bottomAnchor, constant: -10),
            showLocationButton.rightAnchor.constraint(equalTo: mapView.rightAnchor, constant: -10)
        ])
        NSLayoutConstraint.activate([
            continueButton.topAnchor.constraint(equalTo: commentTextField.bottomAnchor, constant: 20),
            continueButton.leftAnchor.constraint(equalTo: InfoContainer.leftAnchor, constant: 10),
            continueButton.rightAnchor.constraint(equalTo: InfoContainer.rightAnchor, constant: -10),
            continueButton.heightAnchor.constraint(equalToConstant: 50)
        ])
        
        NSLayoutConstraint.activate([
            showLocationButton.widthAnchor.constraint(equalToConstant: 40),
            showLocationButton.heightAnchor.constraint(equalToConstant: 40),
        ])
    }
}

extension MapVC {
    @objc func continueInfos(){
        guard let address = addressTextField.text else { return }
        AddressToolBarItem().update(address)
        dismiss(animated: true)
    }
    
    
    private func setupMap() {
        
        let gestureRecognizer = UITapGestureRecognizer(target: self, action: #selector(handleTap(_:)))
        mapView.addGestureRecognizer(gestureRecognizer)
        
        mapView.showsUserLocation = true
        checkLocationAuthorization()
    }
    
    private func checkLocationAuthorization() {
        locationManager.delegate = self
        
        switch locationManager.authorizationStatus {
        case .authorizedWhenInUse, .authorizedAlways:
            mapView.showsUserLocation = true
        case .notDetermined:
            locationManager.requestWhenInUseAuthorization()
        default:
            break
        }
    }
    
    @objc private func handleTap(_ gesture: UITapGestureRecognizer) {
        let locationInView = gesture.location(in: mapView)
        let coordinate = mapView.convert(locationInView, toCoordinateFrom: mapView)
        
        convertCoordinatesToAddress(coordinate: coordinate) { [self] string in
            addMarker(at: coordinate, adress: string)
            var result = ""
            for item in string.prefix(3) {
                guard let item else { return }
                result += String("\(item), ")
            }
            result = String(result.dropLast(2))
            addressTextField.text = result
        }
    }
    
    func convertCoordinatesToAddress(coordinate: CLLocationCoordinate2D, completion: @escaping ([String?]) -> Void) {
        
        let location = CLLocation(latitude: coordinate.latitude, longitude: coordinate.longitude)
        
        geocoder.reverseGeocodeLocation(location) { placemarks, error in
            if let error = error {
                print("Ошибка обратного геокодирования: \(error.localizedDescription)")
                completion([nil])
                return
            }
            if let placemark = placemarks?.first {
                // Формируем адрес из placemark
                let address = [
                    placemark.thoroughfare,       // Улица
                    placemark.subThoroughfare,   // Номер дома
                    placemark.locality,          // Город
                    placemark.administrativeArea, // Регион/область
                    placemark.postalCode,        // Почтовый индекс
                    placemark.country             // Страна
                ]
                completion(address)
            } else {
                completion([nil])
            }
        }
    }
}

extension MapVC: MKMapViewDelegate {
    
}

extension MapVC: CLLocationManagerDelegate {
    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        checkLocationAuthorization()
    }
}

extension MapVC {
    @objc func dissmiss(){
        dismiss(animated: true)
    }
    private func requestLocationAuthorization() {
        locationManager.requestWhenInUseAuthorization()
    }
    
    @objc private func hideKeyboard(){
        
    }
    @objc private func showUserLocation() {
        
        guard let userLocation = locationManager.location else {
            print("Местоположение пользователя недоступно")
            return
        }
        
        let region = MKCoordinateRegion(
            center: userLocation.coordinate,
            latitudinalMeters: 1000,
            longitudinalMeters: 1000
        )
        mapView.setRegion(region, animated: true)
        
        addMark(at: userLocation.coordinate)
    }
    private func addMark(at coordinate: CLLocationCoordinate2D) {
        mapView.removeAnnotations(mapView.annotations)
        let annotation = MKPointAnnotation()
        annotation.coordinate = coordinate
        mapView.addAnnotation(annotation)
    }
}

extension MapVC {
    private func createTextField(
        placeholder: String? = nil,
        font: UIFont = UIFont.systemFont(ofSize: 16),
        textColor: UIColor = .black,
        cornerRadius: CGFloat = 10,
        backgroundColor: UIColor = .white,
        isSecureTextEntry: Bool = false,
        borderStyle: UITextField.BorderStyle = .roundedRect,
        keyboardType: UIKeyboardType = .default,
        returnKeyType: UIReturnKeyType = .done,
        autocapitalizationType: UITextAutocapitalizationType = .none,
        autocorrectionType: UITextAutocorrectionType = .no,
        textAlignment: NSTextAlignment = .left
        
    ) -> UITextField {
        let textField = UITextField()
        textField.translatesAutoresizingMaskIntoConstraints = false
        textField.placeholder = placeholder
        let placeholderAttributes: [NSAttributedString.Key: Any] = [
            .foregroundColor: UIColor.black,
            .font: UIFont.systemFont(ofSize: 16)
        ]
        textField.font = font
        textField.tintColor = .black
        textField.returnKeyType = .done
        textField.textColor = textColor
        textField.delegate = self
        textField.layer.borderColor = UIColor.gray.cgColor
        textField.layer.borderWidth = 1
        textField.backgroundColor = .white
        textField.layer.cornerRadius = cornerRadius
        textField.isSecureTextEntry = isSecureTextEntry
        textField.borderStyle = borderStyle
        textField.keyboardType = keyboardType
        textField.autocapitalizationType = autocapitalizationType
        textField.autocorrectionType = autocorrectionType
        textField.textAlignment = textAlignment
        return textField
    }
    
}

extension MapVC {
    func subscribeToKeyboardNotifications() {
        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillShow), name: UIResponder.keyboardWillShowNotification, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillHide), name: UIResponder.keyboardWillHideNotification, object: nil)
    }
    
    func unsubscribeFromKeyboardNotifications() {
        NotificationCenter.default.removeObserver(self, name: UIResponder.keyboardWillShowNotification, object: nil)
        NotificationCenter.default.removeObserver(self, name: UIResponder.keyboardWillHideNotification, object: nil)
    }
}

extension MapVC {
    @objc func keyboardWillShow(notification: Notification) {
        guard let userInfo = notification.userInfo,
              let keyboardFrame = userInfo[UIResponder.keyboardFrameEndUserInfoKey] as? CGRect else { return }
        let keyboardHeight = keyboardFrame.height
        UIView.animate(withDuration: 0.3) {
            self.InfoContainer.transform = CGAffineTransform(translationX: 0, y: -keyboardHeight / 1.5)
        }
    }
    @objc func keyboardWillHide(notification: Notification) {
        UIView.animate(withDuration: 0.3) {
            self.InfoContainer.transform = .identity
        }
    }
}

extension MapVC: UITextFieldDelegate {
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        return true
    }
}
