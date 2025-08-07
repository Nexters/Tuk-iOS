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

    init() {
        let container = AppDIContainer.shared
        self._viewModel = StateObject(wrappedValue: container.resolve())
    }

    var body: some View {
        NavigationView {
            GeometryReader { proxy in
                ZStack {
                    HomeBackground()
                        .padding(.top, 30)

                    VStack(spacing: 0) {
                        HomeTopBar()
                            .padding(.vertical, 16)

                        HomeTitleSection(isLoggedIn: $viewModel.isLoggedIn)
                            .padding(.leading, 20)

                        VStack {
                            Spacer()
                            if (viewModel.isLoggedIn) {
                                JoinGroupSection(gatherings: viewModel.gatherings)
                                    .padding(.horizontal, 20)
                            } else {
                                CreateGroupSection()
                            }
                            Spacer()
                        }

                        Spacer()
                            .frame(height: proxy.size.height * (1 / 8))
                    }

                    HomeBottomModalView(modalHeight: $viewModel.modalHeight)
                        .offset(y: viewModel.currentOffsetY + dragOffset)
                        .gesture(
                            DragGesture()
                                .updating($dragOffset) { value, state, _ in
                                    state = value.translation.height
                                }
                                .onEnded { value in
                                    let newHeight = viewModel.calculateNextModalHeight(
                                        from: viewModel.modalHeight,
                                        translation: value.translation.height,
                                        geometry: proxy
                                    )
                                    viewModel.modalHeight = newHeight

                                    withAnimation(.easeInOut) {
                                        viewModel.currentOffsetY = newHeight.offsetY(for: proxy.size.height)
                                    }
                                }
                        )
                        .onAppear {
                            DispatchQueue.main.async {
                                viewModel.currentOffsetY = viewModel.modalHeight.offsetY(for: proxy.size.height)
                            }
                        }
                        .animation(.default, value: dragOffset)
                }
            }
            .onAppear {
                viewModel.fetchUserGatherings()
            }
        }
    }
}

#Preview {
    HomeView()
}
