//
//  Models.swift
//  ProductsCatalogAndFavourites
//
//  Created by Aziz Bibitov on 19/12/2025.
//

import Foundation

struct Product: Identifiable, Codable {
    let id: Int
    let title: String
    let description: String
    let price: String
    let image: String?   // URL string
}
