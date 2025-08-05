//
//  TokenManager.swift
//  Tuk
//
//  Created by 김수민 on 8/2/25.
//

import Foundation

public protocol TokenStorageInterface {
    var accessToken: String { get set }
    var refreshToken: String { get set }
    func clear()
}

public protocol TokenManagerInterface {
    func save(accessToken: String, refreshToken: String)
    func clear()
    func loadAccessToken() -> String
    func loadRefreshToken() -> String
}

public final class TokenManager: TokenManagerInterface {
    private var storage: TokenStorageInterface

    public init(storage: TokenStorageInterface = UserDefaultsHandler()) {
        self.storage = storage
    }

    public func save(accessToken: String, refreshToken: String) {
        //TODO: 로깅
        storage.accessToken = accessToken
        storage.refreshToken = refreshToken
    }

    public func clear() {
        storage.clear()
    }

    public func loadAccessToken() -> String {
        //TODO: 로깅
        return storage.accessToken
    }

    public func loadRefreshToken() -> String {
        //TODO: 로깅
        return storage.refreshToken
    }
}
