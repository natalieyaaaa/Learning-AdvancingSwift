//
//  RestApiView.swift
//  Learn
//
//  Created by natautsu on 25.09.2025.
//

import SwiftUI

struct RestApiView: View {
    
    @State private var user: GithubUser?
    
    var body: some View {
        VStack(spacing: 30) {
            
            AsyncImage(url: URL(string: user?.avatarUrl ?? "")) {image in
                image
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .clipShape(Circle())
                
            } placeholder: {
                Circle()
                .foregroundColor(.gray)
            }  .frame(width: 120, height: 120)
            
            Text(user?.login ?? "Username")
                .font(.title3)
            
            Text(user?.bio ?? "User's bio")
            
            Spacer()
            
        }.task {
            
            do {
                user = try await getUser()
            } catch GHError.invalidUrl {
                print("Invalid URL")
            } catch GHError.invalidData {
                print("Invalid Data")
            } catch GHError.invalidResponse {
                print("Invalid Response")
            } catch {
                print("Unknown Error")
            }
        }
    }
    
    func getUser() async throws -> GithubUser {
        let endpoint = "https://api.github.com/users/natalieyaaaa"
        
        guard let url = URL(string: endpoint) else { throw GHError.invalidUrl }
        
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let response = response as? HTTPURLResponse, response.statusCode == 200 else {
            throw GHError.invalidResponse
        }
        
        do {
            
            let decoder = JSONDecoder()
            decoder.keyDecodingStrategy = .convertFromSnakeCase
            return try decoder.decode(GithubUser.self, from: data)
            
        } catch {
            
            throw GHError.invalidData
        }
    }
}

#Preview {
    RestApiView()
}

struct GithubUser: Codable {
    let login: String
    let avatarUrl: String
    let bio: String
}

enum GHError: Error {
    case invalidUrl
    case invalidResponse
    case invalidData
}
