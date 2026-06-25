//
//  ContentView.swift
//  FruitMarket
//
//  Created by KWON HYUKMIN on 5/14/26.
//

import SwiftUI

struct HomeView: View {
    let store: Store
//    let store: Store // 대신 #preview에서 HomeView(store : Store()) 로 작성해줘야 함
    // 테스트용 데이터, 샘플 데이터, 실제 데이터 등을 바꿔 끼우기 좋기 때문
    
    var body: some View {
        NavigationView {
            List(store.products) { product in
                NavigationLink(destination: ProductDetailView(product: product)) {
                    ProductRow(product: product)
                }
            }.navigationTitle("과일마트")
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
