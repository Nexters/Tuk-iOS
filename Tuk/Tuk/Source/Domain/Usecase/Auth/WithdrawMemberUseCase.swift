//
//  WithdrawMemberUseCase.swift
//  Tuk
//
//  Created by 김수민 on 8/8/25.
//

protocol WithdrawMemberUseCaseInterface {
    func execute() async throws
}

final class WithdrawMemberUseCase: WithdrawMemberUseCaseInterface {
    private let memberRepository: MemberRepositoryInterface

    init(memberRepository: MemberRepositoryInterface) {
        self.memberRepository = memberRepository
    }

    func execute() async throws {
        try await memberRepository.withdraw()
        UserDefaultsHandler().clear()
    }
}
