//
//  ContentView.swift
//  FruitMarket
//
//  Created by KWON HYUKMIN on 5/14/26.
//

import SwiftUI

struct HomeView: View {
    let store: Store
    
    var body: some View {
        List(store.products) { product in ProductRow(product: product)
        }
        
//        VStack {
//            ProductRow(product: productSamples[0])
//            ProductRow(product: productSamples[1])
//            ProductRow(product: productSamples[2])
//        }
    }
}

#Preview {
    HomeView(store: Store())
}
