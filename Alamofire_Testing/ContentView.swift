//
//  ContentView.swift
//  Alamofire_Testing
//
//  Created by So Chetra on 14/9/25.
//

import SwiftUI
struct User: Identifiable,Codable {
    let id: String
    let name: String
    let email: String
    let age: Int
}
struct ContentView: View {
    @StateObject var userService = UserService()
    var body: some View {
        NavigationStack{
            VStack {
                if let errorMessage = userService.errorMessage {
                    Text("Error is : \(errorMessage)")
                        .foregroundStyle(.red)
                }
                if userService.users.isEmpty && userService.errorMessage == nil {
                    Text("Fetch User...")
                } else {
                    List(userService.users){ user in
                        VStack(alignment: .leading){
                            Text("Username is : \(user.name)")
                                .font(.headline)
                            Text("Email is : \(user.email)")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                            Text("Age is : \(user.age)")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                    }
                }
            }
            .navigationTitle("Users")
            .onAppear{
                userService.fetchUsers()
            }
        }
    }
}

#Preview {
    ContentView()
}
