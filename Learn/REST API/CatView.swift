//
//  CatView.swift
//  Learn
//
//  Created by natautsu on 25.09.2025.
//

import SwiftUI

struct CatView: View {
    
    @State var cat: Cat?
    
    @State var image: UIImage?
        
    var body: some View {
        VStack {
            
            Image(uiImage: image ?? UIImage(systemName: "photo")!)
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(width: 120, height: 120)
                .clipShape(Circle())
            
            Text(cat?.name ?? "None")
            
            Text(cat?.countryCode ?? "None")
            
        }.task {
            
            do {
                try await getPhoto()
                try await getCat()
            } catch {
                print("error")
            }
        }
    }
    
    func getCat() async throws {
        
        let endpoint = "https://api.thecatapi.com/v1/breeds?limit=1"
        
        guard let url = URL(string: endpoint) else {return}
        
        let (data, response) = try await URLSession.shared.data(from: url)
        
            if let response = response as? HTTPURLResponse, response.statusCode == 200 {
                
                do {
                    let decoder = JSONDecoder()
                    decoder.keyDecodingStrategy = .convertFromSnakeCase
                    
                    let cats = try decoder.decode([Cat].self, from: data)
                    
                    cat = cats[0]
                    
                } catch {
                   print("error")
                }
            }
    }
    
    func getPhoto() async throws {

        let endpoint = "https://api.thecatapi.com/v1/images/search"

        guard let url = URL(string: endpoint) else {return}

          URLSession.shared.dataTask(with: url) { data, response, error in

            guard let response = response as? HTTPURLResponse, response.statusCode == 200 else {return}
            guard let data = data else {return}
            
            guard error == nil else {return}

            do {
                if let json = try JSONSerialization.jsonObject(with: data) as? [[String: Any]] {
                    
                    let first = json.first
                    
                    if  let photoUrl = first?["url"] as? String {
                        
                        guard let photoURL = URL(string: photoUrl) else {return}
                        
                        URLSession.shared.dataTask(with: photoURL) { data, response, error in
                            
                            if let data = data, let image = UIImage(data: data) {
                                DispatchQueue.main.async {
                                    self.image = image
                                }
                            }
                        }.resume()
                    }
                }
                
            } catch {
                print("error")
            }
          }.resume()
    }

}

#Preview {
    CatView()
}

struct Cat: Codable {
    var name: String
    var countryCode: String
}
