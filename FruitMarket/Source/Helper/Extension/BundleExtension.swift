//
//  BundleExtension.swift
//  FruitMarket
//
//  Created by KWON HYUKMIN on 6/24/26.
//

import SwiftUI

/**
 이 코드는 파일명을 전달받아 앱 번들에 있는 JSON 파일에 접근한 뒤, JSON 형태의 데이터를 Foundation 프레임워크에서 사용할 수 있는 타입으로 변환하는 기능을 합니다.

 이때 JSONDecoder의 decode 메서드를 사용하려면 변환 대상 타입이 반드시 Decodable 프로토콜을 준수해야 합니다. 따라서 JSON 데이터를 Product 타입으로 변환하려면 Product 구조체에 Decodable 프로토콜을 채택해야 합니다.
 */

extension Bundle {
    func decode<T: Decodable>(filename: String, as type: T.Type) -> T {
        guard let url = self.url(forResource: filename, withExtension: nil) else {
            fatalError("번들에 \(filename)이 없습니다.")
        }
        
        guard let data = try? Data(contentsOf: url) else {
            fatalError("\(url)로부터 데이터를 불러올 수 없습니다.")
        }
        
        guard let decodedData = try? JSONDecoder().decode(T.self, from: data)
        else {
            fatalError("데이터 복호화에 실패하였습니다.")
        }
        
        return decodedData
    }
    
}
