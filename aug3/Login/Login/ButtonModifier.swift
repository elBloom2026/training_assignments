//
//  IconModifier 2.swift
//  Login
//
//  Created by Elchanan Bloom on 8/9/26.
//


//
//  IconModifier.swift
//  Login
//
//  Created by Elchanan Bloom on 8/9/26.
//


import SwiftUI


struct ButtonModifier: ViewModifier {
    func body(content: Content) -> some View {
        content
            .buttonStyle(.borderedProminent)
            .tint(.accentColor)
    }
}

extension View {
    func filledButton() -> some View {
        self.modifier(ButtonModifier())
    }
}
