//
//  APIService.swift
//  ProductsCatalogAndFavourites
//
//  Created by Aziz Bibitov on 19/12/2025.
//

import Foundation
import Combine


class APIService: ObservableObject {
    @Published var products: [Product] = []
    
    let baseURL = "http://192.168.31.169:8002/api/"
    
    func fetchProducts() async {
        guard let url = URL(string: "\(baseURL)products/") else { return }
        
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            let decoded = try JSONDecoder().decode([Product].self, from: data)
            
            DispatchQueue.main.async {
                self.products = decoded
            }
        } catch {
            print("Fetch error: \(error)")
        }
    }
    
    // MARK: Toggle favorite
    func toggleFavorite(productId: Int) async -> Bool? {
        guard let url = URL(string: "\(baseURL)favorites/toggle/\(productId)/") else { return nil }
        
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        // Add auth token if needed
        // request.setValue("Token YOUR_AUTH_TOKEN", forHTTPHeaderField: "Authorization")
        
        do {
            let (data, _) = try await URLSession.shared.data(for: request)
            if let response = try? JSONSerialization.jsonObject(with: data) as? [String: String] {
                return response["status"] == "added"
            }
        } catch {
            print("Toggle favorite error: \(error)")
        }
        return nil
    }
}

