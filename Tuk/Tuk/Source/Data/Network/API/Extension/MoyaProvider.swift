//
//  MoyaProvider.swift
//  Tuk
//
//  Created by 김수민 on 7/31/25.
//

import Foundation
import Moya

extension MoyaProvider {
    func asyncRequest<T: Decodable>(_ target: Target, type: T.Type) async throws -> T {
        let response = try await asyncRequest(target)
        let decoder = JSONDecoder()
        let wrapper = try decoder.decode(APIResponseWrapper<T>.self, from: response.data)
        if wrapper.success, let data = wrapper.data {
            return data
        } else {
            // TODO: 에러 처리
            return try decoder.decode(T.self, from: response.data)
        }
    }
    
    func asyncRequest(_ target: Target) async throws -> Response {
        return try await withCheckedThrowingContinuation { continuation in
            self.request(target) { result in
                switch result {
                case .success(let response):
                    continuation.resume(returning: response)
                case .failure(let error):
                    continuation.resume(throwing: error)
                }
            }
        }
    }
}
