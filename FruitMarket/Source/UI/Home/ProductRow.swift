//
//  ProductRow.swift
//  FruitMarket
//
//  Created by KWON HYUKMIN on 5/14/26.
//
import SwiftUI

struct ProductRow: View {
    let product: Product
    
    var body: some View {
        HStack {
            productImage
            productDescription
        }
        .frame(height: 150)
        .background(Color.primary.colorInvert())
        .cornerRadius(6)
        .shadow(color: Color.primaryShadow, radius: 1, x:2, y:2)
        .padding(.vertical, 8)
    }
    
   
}

// 기본 타입에서는 프로퍼티를 정의하고, 뷰 프로토콜의 핵심인 body를 구현하는 작업만 담당하고, 그 외에는 확장 영역으로 명확하게 구분
// - 코드 관리 수월한 장점
// - 기능상의 차이 없음
private extension ProductRow {
    
    var productImage: some View {
        Image(product.imageName)
            .resizable()
            .scaledToFill()
            .frame(width: 140)
            .clipped()
    }
    
    var productDescription: some View {
        VStack (alignment: .leading){
            Text(product.name)
                .font(.headline)
                .fontWeight(.bold)
                .padding(.bottom, 6)
            Text(product.description)
                .font(.footnote)
                .foregroundColor(Color.secondaryText)
            
            Spacer()
            
            footerView
        }
        .padding([.leading, .bottom], 12)
        .padding([.trailing, .top])
    }
    
    var footerView: some View {
        HStack(spacing: 0) {
            Text("₩")
                .font(.footnote) + Text("\(product.price)").font(.headline)
            
            Spacer()
            
            Image(systemName: "heart")
                .imageScale(.large)
                .foregroundColor(Color.peach) // asset 내부의 Peach 컬러 사용
                .frame(width: 32, height: 32)
            
            Image(systemName: "cart")
                .foregroundColor(Color.peach) // asset 내부의 Peach 컬러 사용
                .frame(width: 32, height: 32)
        }
    }
}
