//
//  UserView.swift
//  JsonExp
//
//  Created by Elchanan Bloom on 8/10/26.
//

import SwiftUI

struct UserView: View {
    let user: User
    @StateObject var userViewLogic = UserViewLogic()
    var body: some View {
        VStack {
            Text(user.name.capitalized.prefix(1))
                .font(.system(size: 24, weight: .bold, design: .rounded))
                .frame(width: 50, height: 50)
                .background(Color.blue)
                .foregroundStyle(.white)
                .clipShape(Circle())
            Text("@\(user.username)")
                .padding(.bottom, 10)
                Text(user.name)
                    .bold()
                Text(user.email)
 
                
            List {
                Section(header: Text("Posts")) {
                    ForEach(userViewLogic.posts) { post in
                        VStack(alignment: .leading) {
                            Text(post.title)
                                .font(.headline)
                            Text(post.body)
                                .font(.body)
                        }
                        .padding()
                    }
                    .listStyle(.plain)
                }
            }
            .listStyle(.grouped)
        }
        .onAppear {
            userViewLogic.getPosts(userId: user.id)
        }
    }
}

#Preview {
    UserView(user: User(id: 1, name: "Semantha Bauch", username: "Semantha", email: "some@some.com"))
}
