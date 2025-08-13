//
//  UserDefaultHandler.swift
//  Tuk
//
//  Created by 김수민 on 8/2/25.
//

import Foundation

public final class UserDefaultsHandler: TokenStorageInterface {
    private let defaults = UserDefaults.standard

    private enum Key: String {
        case accessToken
        case refreshToken
        case memberId
        case userName
        case isAutoLogin
        case isFirstLogin
    }

    public init() {}

    public var accessToken: String {
        get { defaults.string(forKey: Key.accessToken.rawValue) ?? "" }
        set { defaults.setValue(newValue, forKey: Key.accessToken.rawValue) }
    }

    public var refreshToken: String {
        get { defaults.string(forKey: Key.refreshToken.rawValue) ?? "" }
        set { defaults.setValue(newValue, forKey: Key.refreshToken.rawValue) }
    }

    public var memberId: Int {
        get { defaults.integer(forKey: Key.memberId.rawValue) }
        set { defaults.setValue(newValue, forKey: Key.memberId.rawValue) }
    }
    
    public var userName: String {
        get { defaults.string(forKey: Key.userName.rawValue) ?? "" }
        set { defaults.setValue(newValue, forKey: Key.userName.rawValue) }
    }
    
    public var isAutoLogin: Bool {
        get { defaults.bool(forKey: Key.isAutoLogin.rawValue) }
        set { defaults.setValue(newValue, forKey: Key.isAutoLogin.rawValue) }
    }

    public var isFirstLogin: Bool {
        get { defaults.bool(forKey: Key.isFirstLogin.rawValue) }
        set { defaults.setValue(newValue, forKey: Key.isFirstLogin.rawValue) }
    }
    
    public func clear() {
        defaults.removeObject(forKey: Key.accessToken.rawValue)
        defaults.removeObject(forKey: Key.refreshToken.rawValue)
        defaults.removeObject(forKey: Key.memberId.rawValue)
        defaults.removeObject(forKey: Key.userName.rawValue)
        defaults.removeObject(forKey: Key.isAutoLogin.rawValue)
        defaults.removeObject(forKey: Key.isFirstLogin.rawValue)
    }
}
