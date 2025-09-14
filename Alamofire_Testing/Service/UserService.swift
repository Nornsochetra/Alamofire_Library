//
//  UserService.swift
//  Alamofire_Testing
//
//  Created by So Chetra on 14/9/25.
//
import Foundation
import Alamofire
class UserService: ObservableObject {
    @Published var users: [User] = []
    @Published var errorMessage: String?
    func fetchUsers() {
        AF.request("https://68c68187442c663bd02734d1.mockapi.io/api/v1/users/get").validate()
            .responseDecodable(of: [User].self){ response in
            switch response.result {
            case .success(let users):
                self.users = users
            case .failure(let error):
                self.errorMessage = error.localizedDescription
            }
        }
    }
}
