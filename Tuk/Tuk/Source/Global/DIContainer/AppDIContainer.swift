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
        // MARK: - Core
        register(BaseAPIClient.self) { DefaultAPIClient() }
        register(TokenManagerInterface.self) { TokenManager() }

        // MARK: - Repositories
        register(GatheringRepositoryInterface.self) {
            GatheringRepository(apiClient: self.resolve())
        }
        register(InvitationRepositoryInterface.self) {
            InvitationRepository(apiClient: self.resolve())
        }
        register(LoginRepositoryInterface.self) {
            LoginRepository(apiClient: self.resolve())
        }
        register(MemberRepositoryInterface.self) {
            MemberRepository(apiClient: self.resolve())
        }
        register(OnBoardingRepositoryInterface.self) {
            OnBoardingRepository(apiClient: self.resolve())
        }
        register(TagRepositoryInterface.self) {
            TagRepository(apiClient: self.resolve())
        }

        // MARK: - UseCases
        register(CreateGatheringUseCaseInterface.self) {
            CreateGatheringUseCase(repository: self.resolve())
        }
        register(CreateInvitationUseCaseInterface.self) {
            CreateInvitationUseCase(repository: self.resolve())
        }
        register(FetchCategoryTagUseCaseInterface.self) {
            FetchCategoryTagUseCase(repository: self.resolve())
        }
        register(FetchGatheringDetailUseCaseInterface.self) {
            FetchGatheringDetailUseCase(repository: self.resolve())
        }
        register(FetchUserGatheringsUseCaseInterface.self) {
            FetchUserGatheringsUseCase(repository: self.resolve())
        }
        register(LoginUsecaseInterface.self) {
            LoginUseCase(repository: self.resolve(), tokenManager: self.resolve())
        }
        register(OnBoardingUseCaseInterface.self) {
            OnBoardingUseCase(repository: self.resolve())
        }
        register(UpdateGatheringUseCaseInterface.self) {
            UpdateGatheringUseCase(repository: self.resolve())
        }
        register(WithdrawMemberUseCaseInterface.self) {
            WithdrawMemberUseCase(memberRepository: self.resolve())
        }

        // MARK: - ViewModels (Singletons)
        let groupKeywordInputVM = GroupKeywordInputViewModel(
            fetchCategoryTagUseCase: self.resolve(),
            createGatheringUseCase: self.resolve()
        )
        services[String(describing: GroupKeywordInputViewModel.self)] = groupKeywordInputVM

        let homeViewModel = HomeViewModel(
            fetchUserGatheringsUseCase: self.resolve()
        )
        services[String(describing: HomeViewModel.self)] = homeViewModel

        let invitationViewModel = InvitationViewModel(
            createInvitationUseCase: self.resolve(),
            fetchUserGatheringsUseCase: self.resolve()
        )
        services[String(describing: InvitationViewModel.self)] = invitationViewModel

        let loginViewModel = LoginViewModel(
            loginUseCase: self.resolve()
        )
        services[String(describing: LoginViewModel.self)] = loginViewModel

        let groupDetailViewModel = GroupDetailViewModel(
            fetchGatheringDetailsUseCase: self.resolve(),
            updateGatheringUseCase: self.resolve()
        )
        services[String(describing: GroupDetailViewModel.self)] = groupDetailViewModel

        let nameSettingViewModel = NameSettingViewModel(
            onBoardingUseCase: self.resolve()
        )
        services[String(describing: NameSettingViewModel.self)] = nameSettingViewModel

        let myPageViewModel = MyPageViewModel(
            withdrawMemberUseCase: self.resolve()
        )
        services[String(describing: MyPageViewModel.self)] = myPageViewModel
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
