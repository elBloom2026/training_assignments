//
//  UsersView.swift
//  JsonExp
//
//  Created by Elchanan Bloom on 8/10/26.
//

import SwiftUI

struct UsersView: View {
    @StateObject var usersViewLogic = UsersViewLogic()
    var body: some View {
        VStack {
            List(usersViewLogic.users, id: \.id) { user in
                NavigationLink(value: Route.user( user)) {
                    HStack {
                        Text(user.name.capitalized.prefix(1))
                            .font(.system(size: 24, weight: .bold, design: .rounded))
                            .frame(width: 50, height: 50)
                            .background(Color.blue)
                            .foregroundStyle(.white)
                            .clipShape(Circle())
                        VStack(alignment: .leading) {
                            Text(user.name)
                                .font(.headline)
                            Text("@\(user.username)")
                                .font(.subheadline)
                        }
                    }
                }
                
            }
            .listStyle(.plain)
            .navigationBarTitle("Users")
        }
        .padding()
        .onAppear {
            self.usersViewLogic.getUsers()
            
        }
    }
}

#Preview {
    UsersView()
}
