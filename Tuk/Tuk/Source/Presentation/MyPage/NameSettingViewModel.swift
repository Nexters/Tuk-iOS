//
//  NameSettingViewModel.swift
//  Tuk
//
//  Created by 김수민 on 8/8/25.
//

import Foundation

class NameSettingViewModel: ObservableObject {
    @Published var inputText: String = UserDefaultsHandler().userName
    public var currentName: String = UserDefaultsHandler().userName

    private let onBoardingUseCase: OnBoardingUseCaseInterface
    
    init(onBoardingUseCase: OnBoardingUseCaseInterface) {
        self.onBoardingUseCase = onBoardingUseCase
    }

    func viewAppear() {
        currentName = UserDefaultsHandler().userName
    }

    func updateName() {
        Task {
            do {
                try await onBoardingUseCase.updateName(name: inputText)
            } catch {

            }
        }
    }
}
