//
//  MyPageViewModel.swift
//  Tuk
//
//  Created by 김수민 on 8/8/25.
//

import Foundation

class MyPageViewModel: ObservableObject {
    @Published var isShowingAlert = false
    @Published var showWithdrawAlert = false
    @Published var detail: GatheringDetail?
    
    private let withdrawMemberUseCase: WithdrawMemberUseCaseInterface
    
    init(withdrawMemberUseCase: WithdrawMemberUseCaseInterface) {
        self.withdrawMemberUseCase = withdrawMemberUseCase
    }

    
    public func performLogout() {
        // TODO: 로그아웃 처리 로직
        print("로그아웃 되었습니다.")
    }

    public func withdraw() {
        Task {
            do {
                try await withdrawMemberUseCase.execute()
            } catch {
                
            }
        }
    }
}
