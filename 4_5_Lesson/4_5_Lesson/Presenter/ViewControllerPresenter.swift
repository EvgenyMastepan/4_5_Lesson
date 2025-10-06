//
//  ViewControllerPresenter.swift
//  4_5_Lesson
//
//  Created by Evgeny Mastepan on 06.10.2025.
//

import UIKit

protocol ViewControllerPresenterProtocol {
    func fetchImages(query: String)
    func saveCurrentImage(cat: Cat?)
}

class ViewControllerPresenter: ViewControllerPresenterProtocol {
    
    weak var view: ViewControllerProtocol?
    var network: NetworkProtocol
    private var currentCat: Cat?
    
    init(view: ViewControllerProtocol?, network: NetworkProtocol) {
        self.view = view
        self.network = network
    }
    
    func fetchImages(query: String) {
        network.getRandomPhoto(query: query) { [weak self] result in
            switch result {
            case .success(let catImage):
                guard let catImage else { return }
                
                let imageURL = URL(string: catImage.url)
                
                DispatchQueue.main.async {
                    self?.view?.reloadImage(url: imageURL, cat: catImage)
                }
                self?.currentCat = catImage
            
            case .failure(let error):
                print(error)
            }
            
        }
    }
    
    func saveCurrentImage(cat: Cat?) {
        guard let cat,
              let image = view?.getCurrentImage(),
              let imageData = image.jpegData(compressionQuality: 0.8)
        else {
                  view?.showStatus(message: "Страшноужасная ошибка", color: .red)
                  return
        }
        let fileName = "cat_\(cat.id).jpg"
        let savedFileName = UserDefaults.standard.stringArray(forKey: "savedCatImages") ?? []
        
        if savedFileName.contains(fileName) {
            view?.showStatus(message: "Файл с таким именем уже существует!", color: .red)
        } else {
            guard let documentsURL = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first else { return }
            print("Где посмотреть файлы: \(documentsURL)")
            let fileURL = documentsURL.appendingPathComponent(fileName)
            do {
                try imageData.write(to: fileURL)
                view?.showStatus(message: "Файл с именем \(fileName) сохранён успешно", color: .saveButtonBackgroundColor)
                
                var updatedFileNames = savedFileName
                updatedFileNames.append(fileName)
                UserDefaults.standard.set(updatedFileNames, forKey: "savedCatImages")
            } catch {
                view?.showStatus(message: "Ошибка сохранения файла!", color: .red)
            }
        }
        
    }
    
}
