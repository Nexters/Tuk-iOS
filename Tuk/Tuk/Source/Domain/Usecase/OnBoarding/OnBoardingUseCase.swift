//
//  OnBoardingUseCase.swift
//  Tuk
//
//  Created by 김수민 on 8/8/25.
//

import Foundation

protocol OnBoardingUseCaseInterface {
    func updateName(name: String) async throws
}

final class OnBoardingUseCase: OnBoardingUseCaseInterface {
    private let repository: OnBoardingRepositoryInterface
    
    init(repository: OnBoardingRepositoryInterface) {
        self.repository = repository
    }
    
    func updateName(name: String) async throws {
        try await repository.updateName(name: name)
        UserDefaultsHandler().userName = name
    }
}
