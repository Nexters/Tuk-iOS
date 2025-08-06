//
//  SecretManager.swift
//  Tuk
//
//  Created by 김수민 on 8/6/25.
//

import Foundation

struct SecretManager {
    static var serverIP: String? {
        guard let url = Bundle.main.url(forResource: "Secrets", withExtension: "plist"),
              let data = try? Data(contentsOf: url),
              let plist = try? PropertyListSerialization.propertyList(from: data, options: [], format: nil),
              let dict = plist as? [String: Any],
              let ip = dict["ServerIP"] as? String else {
            return nil
        }
        return ip
    }
}
