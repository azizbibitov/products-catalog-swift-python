//
//  ContentView.swift
//  ProductsCatalogAndFavourites
//
//  Created by Aziz Bibitov on 19/12/2025.
//

import SwiftUI

struct ProductListView: View {
    @StateObject var api = APIService()
    
    // 2 flexible columns
    let columns = [
        GridItem(.flexible(), spacing: 10),
        GridItem(.flexible(), spacing: 10)
    ]
    
    var body: some View {
        NavigationView {
            ScrollView {
                LazyVGrid(columns: columns, spacing: 16) {
                    ForEach(api.products) { product in
                        NavigationLink(destination: ProductDetailView(product: product)) {
                            VStack(spacing: 8) {
                                if let imageUrl = product.image, let url = URL(string: imageUrl) {
                                    AsyncImage(url: url) { phase in
                                        switch phase {
                                        case .empty:
                                            ProgressView()
                                                .frame(height: 120)
                                        case .success(let image):
                                            image
                                                .resizable()
                                                .scaledToFill()
                                                .frame(height: 120)
                                                .clipped()
                                        case .failure(_):
                                            Image(systemName: "photo")
                                                .resizable()
                                                .scaledToFit()
                                                .frame(height: 120)
                                                .foregroundColor(.gray)
                                        @unknown default:
                                            EmptyView()
                                        }
                                    }
                                }
                                
                                Text(product.title)
                                    .font(.headline)
                                    .foregroundColor(.black)
                                    .multilineTextAlignment(.leading)
                                
                                
                                Text(product.description)
                                    .font(.subheadline)
                                    .foregroundColor(.secondary)
                                    .lineLimit(2)
                                    .multilineTextAlignment(.leading)
                                    .padding(.horizontal, 5)
                                
                                Text("$\(product.price)")
                                    .font(.subheadline)
                                    .foregroundColor(.green)
                                    .multilineTextAlignment(.leading)
                                    .padding(.bottom, 5)
                            }
                        }
                        .background(Color(.systemBackground))
                        .cornerRadius(8)
                        .shadow(color: Color.black.opacity(0.4), radius: 2, x: 0, y: 2)
                    }
                }
                .padding(.horizontal, 16) // padding at screen edges
            }
            .navigationTitle("Products")
            .refreshable {
                await api.fetchProducts()
            }
            
        }
        .onAppear {
            Task {
                await api.fetchProducts()
            }
        }
    }
}

import SwiftUI

struct ProductDetailView: View {
    let product: Product
    @State private var isFavorite: Bool = false
    @StateObject private var api = APIService()
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                
                // Product Image
                VStack(alignment: .center){
                    if let imageUrl = product.image, let url = URL(string: imageUrl) {
                        AsyncImage(url: url) { phase in
                            switch phase {
                            case .empty:
                                ProgressView()
                                    .frame(height: 300)
                                    .frame(maxWidth: .infinity)
                            case .success(let image):
                                image
                                    .resizable()
                                    .scaledToFill()
                                    .frame(width: 300, height: 300)
                                    .clipped()
                            case .failure(_):
                                Image(systemName: "photo")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(height: 300)
                                    .frame(maxWidth: .infinity)
                                    .foregroundColor(.gray)
                            @unknown default:
                                EmptyView()
                            }
                        }
                    }
                }
                .padding(.horizontal)
                .frame(maxWidth: .infinity)

                
                // Product Info
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Text(product.title)
                            .font(.title2)
                            .fontWeight(.bold)
                            .multilineTextAlignment(.leading)
                        
                        Spacer()
                        
                        // Favorite button placeholder
                        Button(action: {
                            Task {
                                if let added = await api.toggleFavorite(productId: product.id) {
                                    isFavorite = added
                                }
                            }
                        }) {
                            Image(systemName: isFavorite ? "heart.fill" : "heart")
                                .foregroundColor(isFavorite ? .red : .gray)
                                .font(.title2)
                        }
                    }
                    
                    Text(product.description)
                        .font(.body)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.leading)
                    
                    Text("$\(product.price)")
                        .font(.title3)
                        .fontWeight(.semibold)
                        .foregroundColor(.green)
                }
                .padding(.horizontal)
                
                Spacer()
            }
        }
        .navigationTitle(product.title)
        .navigationBarTitleDisplayMode(.inline)
    }
}



#Preview {
    ProductListView()
}
