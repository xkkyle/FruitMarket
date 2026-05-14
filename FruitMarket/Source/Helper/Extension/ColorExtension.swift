//
//  ColorExtension.swift
//  FruitMarket
//
//  Created by KWON HYUKMIN on 5/14/26.
//

import SwiftUI

extension Color {
//    static let peach = Color("peach")
    static let primaryShadow = Color.primary.opacity(0.2)
    static let secondaryText = Color(hex: "#6e6e6e") // hex 컬러를 만들기 위해 생성자와 Scanner를 활용하여 rgb 변수를 생성
    static let background = Color(UIColor.systemGray6) // 라이트모드에서는 연한 회색, 다크모드에서는 검은색에 가까워짐
    
    init(hex: String) {
        let scanner = Scanner(string: hex)
        _ = scanner.scanString("#") // scanString - iOS 13.0부터 지원
        
        var rgb: UInt64 = 0
        
        // 문자열을 Int64 타입으로 변환하여 rgb 변수에 저장
        // 변환할 수 없다면, 0으로 저장
        
        scanner.scanHexInt64(&rgb)
        
        
        let r = Double((rgb >> 16) & 0xFF) / 255.0
        let g = Double((rgb >> 8) & 0xFF) / 255.0
        let b = Double((rgb >> 0) & 0xFF) / 255.0
        
        self.init(red: r, green: g, blue: b)
    }
}
