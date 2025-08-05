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

    public func clear() {
        defaults.removeObject(forKey: Key.accessToken.rawValue)
        defaults.removeObject(forKey: Key.refreshToken.rawValue)
    }
}
