//
//  ContentView.swift
//  FruitMarket
//
//  Created by KWON HYUKMIN on 5/14/26.
//

import SwiftUI

struct HomeView: View {
    var body: some View {
        VStack {
            ProductRow(product: productSamples[0])
            ProductRow(product: productSamples[1])
            ProductRow(product: productSamples[2])
        }
    }
}

#Preview {
    HomeView()
}
