//
//  ProductDetailView.swift
//  FruitMarket
//
//  Created by KWON HYUKMIN on 6/25/26.
//

import SwiftUI

struct ProductDetailView: View {
    let product: Product
    
    var body: some View {
        VStack(spacing: 0) {
            productImage
            orderView
        }.edgesIgnoringSafeArea(.top) // 기본적으로 View는 Safe Area를 기준으로 레이아웃이 구성되지만, edgesIgnoringSafeArea 수식어를 활용하여 지정한 방향의 안전 영역을 무시할 수 있다.
    }
}


extension ProductDetailView {
    var productImage: some View {
        GeometryReader { _ in
            Image(product.imageName)
                .resizable()
                .scaledToFill()
        }
    }
    
    var orderView: some View {
        GeometryReader { geometry in
            VStack(alignment: .leading) {
                self.productDescription
                Spacer()
                self.priceInfo
                self.placeOrderButton
            }
            .frame(height: geometry.size.height + 10)
            .padding(32)
            .background(.white)
            .cornerRadius(16)
            .shadow(color: .black.opacity(0.2), radius: 10, x: 0, y: -5)
        }
    }
    
    
    var productDescription: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Text(product.name)
                    .font(.largeTitle)
                    .fontWeight(.medium)
                    .foregroundColor(.black)
                Spacer()
                Image(systemName: "heart")
                    .imageScale(.large)
                    .foregroundColor(.peach)
                    .frame(width: 32, height: 32)
            }
            Text(splitText(product.description)).foregroundColor(.secondaryText)
                .fixedSize()
        }
    }
    
    var priceInfo: some View {
        HStack {
            (Text("₩") + Text("\(product.price)").font(.title)).fontWeight(.medium)
            Spacer()
            // 수량 선택 버튼이 들어갈 위치 - Chapter 5
        }.foregroundColor(.black)

    }
    
    var placeOrderButton: some View {
        Button(action : {} ) {
            Capsule()
                .fill(.peach)
                .frame(maxWidth: .infinity, minHeight: 30, maxHeight: 55)
                .overlay(Text("주문하기")
                    .font(.system(size: 20))
                    .fontWeight(.medium)
                    .foregroundColor(.white))
                .padding(.vertical, 8)
        }
    }
    
    func splitText(_ text: String) -> String {
        guard !text.isEmpty else { return text }
        let centerIdx = text.index(text.startIndex, offsetBy: text.count / 2)
        
        let centerSpaceIdx = text[..<centerIdx].lastIndex(of: " ") ?? text[centerIdx...].firstIndex(of:  " ") ?? text.index(before: text.endIndex)
        
        let afterSpaceIdx = text.index(after: centerSpaceIdx)
        
        let lhsString = text[..<afterSpaceIdx].trimmingCharacters(in: .whitespaces)
        
        let rhsString = text[afterSpaceIdx...].trimmingCharacters(in: .whitespaces)
        return String(lhsString + "\n" + rhsString)
        
    }
    
}

#Preview {
    ProductDetailView(product: productSamples[0])
}
