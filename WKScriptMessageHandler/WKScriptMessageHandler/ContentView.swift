//
//  ContentView.swift
//  WKScriptMessageHandler
//
//  Created by Sachin Daingade on 13/08/26.
//

import SwiftUI

struct ContentView: View {
    @State private var loggedInUser: String?
    @State private var alertMessage = ""
    @State private var showAlert = false
    
    var body: some View {
        VStack{
            WebViewBridge() { data in
                let username = data["username"] as? String ?? ""
                let password = data["password"] as? String ?? ""
                print("Received from HTML UserName: \(username)  \n   password: \(password)")
            }
            .edgesIgnoringSafeArea(.all)
        }
        .alert(isPresented: $showAlert) {
            Alert(title: Text("Notice"), message: Text(alertMessage), dismissButton: .default(Text("OK")))
        }
    }
}

#Preview {
    ContentView()
}
