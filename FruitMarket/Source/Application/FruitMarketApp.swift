//
//  FruitMarketApp.swift
//  FruitMarket
//
//  Created by KWON HYUKMIN on 5/14/26.
//

import SwiftUI

@main
struct FruitMarketApp: App {
    var body: some Scene {
        WindowGroup {
            HomeView(store: Store())
        }
    }
}
