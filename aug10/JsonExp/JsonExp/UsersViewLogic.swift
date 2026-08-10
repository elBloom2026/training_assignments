//
//  UserViewLogic.swift
//  JsonExp
//
//  Created by Elchanan Bloom on 8/10/26.
//

import Foundation
import Combine

class UsersViewLogic: ObservableObject {
    @Published var users: [User] = []
    
    func getUsers() {
        
        guard let url = URL(string: "https://jsonplaceholder.typicode.com/users") else { return }
        
        let urlSession = URLSession.shared
        
        let task = urlSession.dataTask(with: url) { (data, response, error) in
            guard let data = data else { return }
            DispatchQueue.main.async {
                do {
                    let users = try JSONDecoder().decode([User].self, from: data)
                    self.users = users
                } catch {
                    print(error.localizedDescription)
                }
            }
        }
        task.resume()
    }
}
