//
//  ViewController.swift
//  4_5_Lesson
//
//  Created by Evgeny Mastepan on 06.10.2025.
//

import UIKit
import Kingfisher

protocol ViewControllerProtocol: AnyObject {
    func reloadImage(url: URL?, cat: Cat?)
    func getCurrentImage() -> UIImage?
    func showStatus(message: String, color: UIColor)
}

class ViewController: UIViewController, ViewControllerProtocol {
    
    var presenter: ViewControllerPresenterProtocol?
    var currentCat: Cat?
    
    lazy var titul: UILabel = {
        $0.text = "Случайные кисоньки"
        $0.textColor = .buttonBackgroundColor
        $0.textAlignment = .center
        $0.translatesAutoresizingMaskIntoConstraints = false
        $0.font = UIFont.systemFont(ofSize: 24, weight: .bold)
        return $0
    }(UILabel())
    
    lazy var statusBarLabel: UILabel = {
        $0.backgroundColor = .backgroundColor
        $0.text = "Status Bar"
        $0.textColor = .systemBlue // Цвет по умолчанию
        $0.textAlignment = .center
        $0.translatesAutoresizingMaskIntoConstraints = false
        $0.font = UIFont.systemFont(ofSize: 14, weight: .regular)
        return $0
    }(UILabel())
    
    lazy var image: UIImageView = {
        $0.contentMode = .scaleAspectFill
        $0.clipsToBounds = true
        $0.layer.cornerRadius = 15
        $0.backgroundColor = .gray
        $0.translatesAutoresizingMaskIntoConstraints = false
        return $0
    }(UIImageView())
    
    private var saveButton: UIButton = {
        $0.translatesAutoresizingMaskIntoConstraints = false
        $0.layer.cornerRadius = 15
        $0.backgroundColor = .saveButtonBackgroundColor
        $0.setImage(UIImage(systemName: "square.and.arrow.down.fill"), for: .normal)
        $0.tintColor = .white
        return $0
    }(UIButton())
    
    private lazy var reloadButton: UIButton = {
        $0.translatesAutoresizingMaskIntoConstraints = false
        $0.layer.cornerRadius = 15
        $0.backgroundColor = .buttonBackgroundColor
        $0.setImage(UIImage(systemName: "repeat.circle"), for: .normal)
        $0.tintColor = .white
        return $0
    }(UIButton(primaryAction: reloadAction))
    
    private lazy var reloadAction = UIAction { _ in
        self.presenter?.fetchImages(query: "")
    }
    
    private lazy var saveAction = UIAction { _ in
        self.statusBarLabel.textColor = .saveButtonBackgroundColor
        self.statusBarLabel.text = "Image Saved!"
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .black
        setupConstraints()
        presenter?.fetchImages(query: "")
        saveButton.addTarget(self, action: #selector(saveButtonTapped), for: .touchUpInside)
    }

    private func setupConstraints() {
        view.addSubview(titul)
        view.addSubview(image)
        view.addSubview(reloadButton)
        view.addSubview(saveButton)
        view.addSubview(statusBarLabel)
        NSLayoutConstraint.activate([
            titul.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 15),
            titul.heightAnchor.constraint(equalToConstant: 50),
            titul.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 15),
            titul.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -15),
            
            image.topAnchor.constraint(equalTo: titul.bottomAnchor, constant: 15),
            image.bottomAnchor.constraint(equalTo: view.centerYAnchor),
            image.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 15),
            image.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -15),
            
            reloadButton.topAnchor.constraint(equalTo: image.bottomAnchor, constant: 15),
            reloadButton.heightAnchor.constraint(equalToConstant: 50),
            reloadButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 15),
            reloadButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -15),
            
            saveButton.topAnchor.constraint(equalTo: reloadButton.bottomAnchor, constant: 15),
            saveButton.heightAnchor.constraint(equalToConstant: 50),
            saveButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 15),
            saveButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -15),
            
            statusBarLabel.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
            statusBarLabel.heightAnchor.constraint(equalToConstant: 20),
            statusBarLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 15),
            statusBarLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -15),
            
            
        ])
    }
    
    func reloadImage(url: URL?, cat: Cat?) {
        self.image.kf.setImage(with: url)
        self.currentCat = cat
    }
    
    @objc private func saveButtonTapped() {
        presenter?.saveCurrentImage(cat: currentCat)
    }
    
    func getCurrentImage() -> UIImage? {
        return image.image
    }
    
    func showStatus(message: String, color: UIColor) {
        statusBarLabel.text = message
        statusBarLabel.textColor = color
    }
    

}
