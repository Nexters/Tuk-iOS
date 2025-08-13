//
//  AppDIContainer.swift
//  Tuk
//
//  Created by 김수민 on 7/31/25.
//

import Foundation
import SwiftUI

// MARK: - DIContainer Protocol
protocol AppDIContainerInterface {
    func resolve<T>() -> T
    func register<T>(_ type: T.Type, factory: @escaping () -> T)
}

// MARK: - DIContainer Implementation
class AppDIContainer: AppDIContainerInterface, ObservableObject {
    static let shared = AppDIContainer()
    
    private var services: [String: Any] = [:]
    private var factories: [String: () -> Any] = [:]
    
    private init() {
        setupDependencies()
    }
    
    func register<T>(_ type: T.Type, factory: @escaping () -> T) {
        let key = String(describing: type)
        factories[key] = factory
    }
    
    func resolve<T>() -> T {
        let key = String(describing: T.self)
        if let service = services[key] as? T {
            return service
        }
        guard let factory = factories[key] else {
            fatalError("Service of type \(T.self) not registered")
        }
        guard let service = factory() as? T else {
            fatalError("Service of type \(T.self) could not be created")
        }
        services[key] = service
        return service
    }
    
    // MARK: - Dependencies Setup
    private func setupDependencies() {
        register(BaseAPIClient.self) {
            DefaultAPIClient()
        }
        
        register(TokenManagerInterface.self) {
            TokenManager()
        }
        
        register(LoginRepositoryInterface.self) {
            LoginRepository(apiClient: self.resolve())
        }
        
        register(LoginUsecaseInterface.self) {
            LoginUseCase(repository: self.resolve(), tokenManager: self.resolve())
        }
        
        register(LoginViewModel.self) {
            LoginViewModel(loginUseCase: self.resolve())
        }
        
        register(GatheringRepositoryInterface.self) {
            GatheringRepository(apiClient: self.resolve())
        }
        
        register(FetchUserGatheringsUseCaseInterface.self) {
            FetchUserGatheringsUseCase(repository: self.resolve())
        }
        
        register(HomeViewModel.self) {
            HomeViewModel(fetchUserGatheringsUseCase: self.resolve())
        }
        
        register(TagRepositoryInterface.self) {
            TagRepository(apiClient: self.resolve())
        }

        register(CreateGatheringUseCaseInterface.self) {
            CreateGatheringUseCase(repository: self.resolve())
        }
        
        register(FetchCategoryTagUseCaseInterface.self) {
            FetchCategoryTagUseCase(repository: self.resolve())
        }

        let groupKeywordInputVM = GroupKeywordInputViewModel(
             fetchCategoryTagUseCase: self.resolve(),
             createGatheringUseCase: self.resolve()
         )
         services[String(describing: GroupKeywordInputViewModel.self)] = groupKeywordInputVM
    }
}

struct DIContainerKey: EnvironmentKey {
    static let defaultValue: AppDIContainer = AppDIContainer.shared
}

extension EnvironmentValues {
    var diContainer: AppDIContainer {
        get { self[DIContainerKey.self] }
        set { self[DIContainerKey.self] = newValue }
    }
}
