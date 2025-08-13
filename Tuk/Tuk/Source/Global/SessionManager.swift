//
//  SessionManager.swift
//  Tuk
//
//  Created by 김수민 on 8/8/25.
//

import Foundation

final class SessionManager: ObservableObject {
    
    @Published var isLoggedIn: Bool = false
    
    private let tokenKey = "authToken"
    
    init() {
        restoreSession()
    }
    
    func restoreSession() {
        isLoggedIn = UserDefaultsHandler().isAutoLogin
    }
    
    func startSession() {
        isLoggedIn = true
        UserDefaultsHandler().isAutoLogin = true
    }
    
    func endSession() {
        self.isLoggedIn = false
        UserDefaultsHandler().clear()
    }
    
    func refreshSession(completion: @escaping (Bool) -> Void) {}
    
    func checkAppVersion() {}
    
    private func decodeUser(from token: String) -> User? {
        return User(id: UUID().uuidString, name: "Unknown User")
    }
}

struct User {
    let id: String
    let name: String
}
