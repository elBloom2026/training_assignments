//
//  Card.swift
//  Bank
//
//  Created by Elchanan Bloom on 8/5/26.
//


import SwiftUI


struct Card<Content: View>: View {
    let backgrounColor: AnyShapeStyle
    let title: String
    let titleColor: Color
    let titleIcon: String?
    let content: Content
    let actionIcon: String?
    let actionText: String?
    
    init(color: some ShapeStyle = Color.white, title: String, titleColor: Color = .black, titleIcon: String? = nil, actionIcon: String? = nil, actionText: String? = nil, @ViewBuilder content: () -> Content) {
        self.backgrounColor = AnyShapeStyle(color)
        self.title = title
        self.titleColor = titleColor
        self.titleIcon = titleIcon
        self.actionIcon = actionIcon
        self.actionText = actionText
        self.content = content()
    }
    
    var body: some View {
        VStack() {
            HStack {
                Text(title)
                    .font(.title3)
                    .foregroundColor(titleColor)
                    .bold()
                if let titleIcon {
                    Image(systemName: titleIcon)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 40, height: 10)
                        .padding(.trailing, 10)
                        .foregroundColor(.white)
                }
                Spacer()
                if let actionIcon {
                        Image(systemName: actionIcon)
                        .rotationEffect(.degrees(90))
                        .font(.title2)
                        .accentColor(.black)
                        .foregroundStyle(.white)
                    }
                if let actionText {
                    Button(actionText) {
                        
                    }
                }
            }
            content
        }
        .padding()
        .background(backgrounColor)
        .cornerRadius(10)
        .shadow(radius: 5)
        .padding()
    }
}
