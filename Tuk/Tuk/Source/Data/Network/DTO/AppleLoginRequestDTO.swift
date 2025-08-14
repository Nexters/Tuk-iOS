//
//  AppleLoginRequestDTO.swift
//  Tuk
//
//  Created by 김수민 on 7/28/25.
//

import Foundation
import AuthenticationServices

public struct AppleLoginRequestDTO: Encodable {
    let idToken: String
    let deviceInfo: DeviceInfo
}

public struct DeviceInfo: Encodable {
    let deviceId: String
    let deviceType: String
    let appVersion: String
    let osVersion: String
    let deviceToken: String
}
