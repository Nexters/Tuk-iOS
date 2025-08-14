//
//  HomeView.swift
//  Tuk
//
//  Created by 김수민 on 7/20/25.
//

import SwiftUI

struct HomeView: View {
    @GestureState var dragOffset: CGFloat = 0
    @StateObject var viewModel: HomeViewModel
    @ObservedObject var invitationViewModel: InvitationViewModel
    @EnvironmentObject var session: SessionManager

    init() {
        let container = AppDIContainer.shared
        self._viewModel = StateObject(wrappedValue: container.resolve())
        self._invitationViewModel = ObservedObject(wrappedValue: container.resolve())
    }

    var body: some View {
        GeometryReader { proxy in
            ZStack {
                HomeBackground()
                    .padding(.top, 30)

                VStack(spacing: 0) {
                    HomeTopBar()
                        .padding(.vertical, 16)
                    HomeTitleSection(isLoggedIn: $session.isLoggedIn)
                        .padding(.leading, 20)

                    VStack {
                        Spacer()
                        if session.isLoggedIn && !(viewModel.gatherings.isEmpty) {
                            JoinGroupSection(selectedGatheringIndex:  $invitationViewModel.selectedGatheringIndex, gatherings: viewModel.gatherings)
                                .padding(.horizontal, 20)
                        } else {
                            CreateGroupSection()
                        }
                        Spacer()
                    }

                    Spacer()
                        .frame(height: proxy.size.height * (1 / 8))
                }
                
                HomeBottomModalView(invitationViewModel: invitationViewModel, modalHeight: $viewModel.modalHeight)
                    .offset(y: viewModel.currentOffsetY)
                    .simultaneousGesture(
                        TapGesture()
                            .onEnded {
                                if viewModel.modalHeight == .low {
                                    withAnimation(.interactiveSpring(response: 0.25, dampingFraction: 0.85)) {
                                        viewModel.modalHeight = .middle
                                        viewModel.currentOffsetY = ModalHeight.middle.offsetY(for: proxy.size.height)
                                    }
                                }
                            }
                    )
                    .gesture(
                        DragGesture()
                            .onChanged { value in
                                // 드래그 중에도 부드럽게 따라오기
                                withAnimation(.interactiveSpring(response: 0.25, dampingFraction: 0.85)) {
                                    viewModel.currentOffsetY = viewModel.modalHeight.offsetY(for: proxy.size.height) + value.translation.height
                                }
                            }
                            .onEnded { value in
                                let newHeight = viewModel.calculateNextModalHeight(
                                    from: viewModel.modalHeight,
                                    translation: value.translation.height,
                                    geometry: proxy
                                )

                                withAnimation(.interactiveSpring(response: 0.25, dampingFraction: 0.85)) {
                                    viewModel.modalHeight = newHeight
                                    viewModel.currentOffsetY = newHeight.offsetY(for: proxy.size.height)
                                }
                            }
                    )
                    .onAppear {
                        DispatchQueue.main.async {
                            viewModel.modalHeight = .low
                            viewModel.currentOffsetY = ModalHeight.low.offsetY(for: proxy.size.height)
                        }
                    }


                if let message = viewModel.toastMessage {
                    VStack {
                        Spacer()
                        Text(message)
                            .padding()
                            .background(Color.black.opacity(0.85))
                            .foregroundColor(.white)
                            .cornerRadius(12)
                            .padding(.bottom, 60)
                            .transition(.move(edge: .bottom).combined(with: .opacity))
                    }
                    .onAppear {
                        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                            withAnimation {
                                viewModel.toastMessage = nil
                            }
                        }
                    }
                }
            }
            .alert(isPresented: $invitationViewModel.showAlert) {
                Alert(
                    title: Text("참여 중인 모임이 없습니다"),
                    message: Text("아직 만들어진 모임이 없어요.\n우리, 먼저 모임부터 만들어볼까요?"),
                    dismissButton: .default(Text("확인")) {
                        viewModel.modalHeight = .low
                        viewModel.currentOffsetY = ModalHeight.low.offsetY(for: proxy.size.height)
                    }
                )
            }
            .onAppear {
                Task {
                    await viewModel.fetchUserGatherings()
                    invitationViewModel.gatherings = viewModel.gatherings
                }
            }
            .onDisappear {
                viewModel.modalHeight = .low
            }
        }
        // 🟢 NotificationCenter에서 메시지 수신하여 토스트 띄움
        .onReceive(NotificationCenter.default.publisher(for: .showToast)) { notification in
            if let msg = notification.object as? String {
                withAnimation {
                    viewModel.toastMessage = msg
                }
            }
        }
    }
}


#Preview {
    HomeView()
}
