//
//  CacheImage.swift
//  Learn
//
//  Created by natautsu on 01.10.2025.
//

import SwiftUI

struct CacheImage: View {
    @StateObject var vm = CacheViewModel()
    
    var body: some View {
        NavigationView {
            VStack {
                
                if let image = vm.catImage {
                    Image(uiImage: image)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 200, height: 200)
                }

                HStack {
                    Button {
                        vm.saveToCache()
                    } label: {
                        Text("Save to cache")
                            .padding()
                            .foregroundStyle(.white)
                            .background(.blue)
                            .cornerRadius(10)
                    }
                    
                    Button {
                        vm.removeFromCache()
                    } label: {
                        Text("Delete from cache")
                            .padding()
                            .foregroundStyle(.white)
                            .background(.red)
                            .cornerRadius(10)
                    }
                }
                
                HStack {
                    Button {
                        vm.getFromCache()
                    } label: {
                        Text("Get from cache")
                            .padding()
                            .foregroundStyle(.white)
                            .background(.green)
                            .cornerRadius(10)
                    }
                    
                    Button {
                        Task {
                            do {
                                try await vm.loadCatphoto()
                            } catch {
                                print("Error loading cat photo")
                            }
                        }
                    } label: {
                        Text("Load from internet")
                            .padding()
                            .foregroundStyle(.white)
                            .background(.yellow)
                            .cornerRadius(10)
                    }
                    
                }
                
                if let image = vm.cachedImage {
                    Image(uiImage: image)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 200, height: 200)
                }
        
            }.navigationTitle("Cache image")
        }
    }
}

class CacheViewModel: ObservableObject {
    
    @Published var image: UIImage? = nil
    @Published var cachedImage: UIImage? = nil
    @Published var catImage: UIImage? = nil
    
    init() {getImageFromAssest()}
    
    let imageString = "catImage"
    let manager = CacheManager.shared
    
    func getImageFromAssest() {
        image = UIImage(named: imageString)
    }
    
    func saveToCache() {
        guard let image = self.image else {return}
        manager.add(image: image, name: imageString)
    }
    
    func removeFromCache() {
        manager.remove(name: imageString)
    }
    
    func getFromCache() {
        cachedImage = manager.get(name: imageString)
    }
    
    func loadCatphoto() async throws {
        let endpoint = "https://api.thecatapi.com/v1/images/search"
        
        guard let url = URL(string: endpoint) else {print("Invalid url"); return}
        
        URLSession.shared.dataTask(with: url) { data, response, error in
            guard error == nil else {print("URLSession error"); return}
            guard let response = response as? HTTPURLResponse, response.statusCode == 200 else {print("Response error"); return}
            
            guard let data = data else {print("Data error"); return}
            
            do {
                if let json = try JSONSerialization.jsonObject(with: data) as? [[String : Any]] {
                   guard let first = json.first else {return}
                   guard let url = first["url"] as? String else {return}
                   guard let photoURl = URL(string: url) else {return}
                    
                    URLSession.shared.dataTask(with: photoURl) { data, response, error in
                        guard error == nil else {print("URLSession photo error"); return}
                        guard let response = response as? HTTPURLResponse, response.statusCode == 200 else {print("Response photo error"); return}
                        
                        guard let data = data else {print("Data photo error"); return}
                        
                        if let image = UIImage(data: data) {
                            DispatchQueue.main.async {
                                self.catImage = image
                                self.manager.add(image: self.catImage!, name: "catImage")
                            }
                        }
                    }.resume()
                }
            } catch {
                print("error")
            }
        }.resume()
    }
}

class CacheManager {
    
    static let shared = CacheManager()
    private init(){}
    
    var imageCache: NSCache<NSString, UIImage> = {
        let cache = NSCache<NSString, UIImage>()
        cache.countLimit = 100
        cache.totalCostLimit = 100 * 1024 * 1024
        return cache
    }()
    
    func add(image: UIImage, name: String) {
        imageCache.setObject(image, forKey: name as NSString)
        print("added")
    }
    
    func remove(name: String) {
        imageCache.removeObject(forKey: name as NSString)
        print("removed from cache")
    }
    
    func get(name: String) -> UIImage? {
        return imageCache.object(forKey: name as NSString)
    }
}

#Preview {
    CacheImage()
}
