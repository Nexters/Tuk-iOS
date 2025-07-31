//
//  BaseAPIClient.swift
//  Tuk
//
//  Created by 김수민 on 7/31/25.
//

import Foundation
import Moya

protocol BaseAPIClient {
    func resolve<T: TargetType>(for targetType: T.Type) -> MoyaProvider<T>
}

final class DefaultAPIClient: BaseAPIClient {
    func resolve<T: TargetType>(for targetType: T.Type) -> MoyaProvider<T> {
        // TODO: Token Plugin 붙이기
        return MoyaProvider<T>(plugins: [NetworkLoggerPlugin()])
    }
}
