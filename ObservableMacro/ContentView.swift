//
//  ContentView.swift
//  ObservableMacro
//
//  Created by Mariam Joglidze on 25.08.25.
//

import SwiftUI

// MARK: - Model
@Observable
class UserProfile {
    var name: String = "Mariami"
    var email: String = "mariami@epam.com"
}

// MARK: - View
struct ProfileView: View {
    @State private var profile = UserProfile()
    
    var body: some View {
        VStack(spacing: 20) {
            Text("User Profile")
                .font(.title)
                .bold()
            
            TextField("Enter name", text: $profile.name)
                .textFieldStyle(.roundedBorder)
                .padding(.horizontal)
            
            TextField("Enter email", text: $profile.email)
                .textFieldStyle(.roundedBorder)
                .padding(.horizontal)
            
            Divider()
            
            Text("Name: \(profile.name)")
            Text("Email: \(profile.email)")
        }
        .padding()
    }
}

#Preview {
    ProfileView()
}

