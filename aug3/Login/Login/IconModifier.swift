//
//  IconModifier.swift
//  Login
//
//  Created by Elchanan Bloom on 8/9/26.
//


import SwiftUI


struct IconModifier: ViewModifier {
    let iconColor: Color
    func body(content: Content) -> some View {
        content
            .aspectRatio(contentMode: .fit)
            .frame(width: 18, height: 18)
            .padding()
            .background(iconColor.opacity(0.3))
            .foregroundColor(iconColor)
            .cornerRadius(25)
    }
}

extension View {
    func icon(color: Color) -> some View {
        self.modifier(IconModifier(iconColor: color))
    }
}
