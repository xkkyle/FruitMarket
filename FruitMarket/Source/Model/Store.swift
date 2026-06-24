//
//  Store.swift
//  FruitMarket
//
//  Created by KWON HYUKMIN on 6/24/26.
//

import Foundation


final class Store {
    var products: [Product]
    
    init(filename: String = "ProductData.json") {
        self.products = Bundle.main.decode(filename: filename, as: [Product].self)
    }
}
