//
//  UserViewLogic.swift
//  JsonExp
//
//  Created by Elchanan Bloom on 8/10/26.
//

import Foundation
import Combine

class UserViewLogic: ObservableObject {
   @Published var posts: [Post] = []
    
    func getPosts(userId: Int) {
        
        guard let url = URL(string: "https://jsonplaceholder.typicode.com/posts") else { return }
        
        let urlSession = URLSession.shared
        
        let task = urlSession.dataTask(with: url) { (data, response, error) in
            guard let data = data else { return }
            DispatchQueue.main.async {
                do {
                    let posts = try JSONDecoder().decode([Post].self, from: data)
                    self.posts = posts.filter { $0.userId == userId }
                } catch {
                    print(error.localizedDescription)
                }
            }
        }
        task.resume()
    }
}
