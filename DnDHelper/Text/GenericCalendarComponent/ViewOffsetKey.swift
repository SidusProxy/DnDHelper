//
//  ViewOffsetKey.swift
//  Ludwig App
//
//  Created by Vito Gallo on 07/01/23.
//

import SwiftUI

struct ViewOffsetKey: PreferenceKey {
    typealias Value = CGFloat
    static var defaultValue = CGFloat.zero
    
    static func reduce(value: inout Value, nextValue: () -> Value) {
        value += nextValue()
    }
}

/// PreferenceKey for a subview to notify superview of its size
struct SizePreferenceKey: PreferenceKey {
    typealias Value = CGSize
    static var defaultValue = CGSize.zero
    
    static func reduce(value: inout Value, nextValue: () -> Value) {
        value = nextValue()
    }
}

//BackgroundGeometryReader
struct SizeModifier: ViewModifier {
    var sizeView: some View {
        GeometryReader{ geometry in
            Color.clear.preference(key: SizePreferenceKey.self, value: geometry.size)
        }
    }

    func body(content: Content) -> some View {
        content.background(sizeView)
    }
}
