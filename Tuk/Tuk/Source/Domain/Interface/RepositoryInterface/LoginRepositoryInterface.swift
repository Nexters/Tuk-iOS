//
//  LoginRepositoryInterface.swift
//  Tuk
//
//  Created by 김수민 on 7/30/25.
//

import Foundation

protocol LoginRepositoryInterface {
    func requestAppleIdentityToken() async throws -> String
    func loginWithApple(idToken: String) async throws -> LoginResponseDTO
}
