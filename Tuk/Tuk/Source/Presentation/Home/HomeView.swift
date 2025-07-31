//
//  HomeView.swift
//  Tuk
//
//  Created by 김수민 on 7/20/25.
//

import SwiftUI

struct HomeView: View {
    @StateObject private var viewModel = HomeViewModel()
    @GestureState private var dragOffset: CGFloat = 0

    var body: some View {
        NavigationView {
            GeometryReader { proxy in
                ZStack {
                    HomeBackground().padding(.top, 110)
                        
                    VStack(spacing: 0) {
                        TopBar()
                            .padding(.vertical, 16)

                        HomeTitleSection()
                            .padding(.top, 20)
                            .padding(.leading, 20)

                        VStack {
                            Spacer()
                            CreateGroupSection()
                            Spacer()
                        }

                        Spacer().frame(height: proxy.size.height * (1 / 8))
                    }

                    BottomModalView(
                        isUp: $viewModel.isModalUp,
                        offset: viewModel.currentOffset(geometry: proxy, dragOffset: dragOffset)
                    )
                    .gesture(
                        DragGesture()
                            .updating($dragOffset) { value, state, _ in
                                state = value.translation.height
                            }
                            .onEnded { value in
                                viewModel.handleDragEnded(value: value, geometry: proxy)
                            }
                    )
                }
            }
        }
    }
}

private struct TopBar: View {
    var body: some View {
        HStack {
            Spacer()
            Button(action: {
            }) {
                Image("ic_person")
                    .resizable()
                    .frame(width: 32, height: 32)
            }.padding(.horizontal, 20)
        }
    }
}

private struct HomeTitleSection: View {
    var body: some View {
        HStack(alignment: .top) {
            Text("누군가 나의 연락을\n기다리고 있을지도")
                .font(.system(size: 26, weight: .bold))
                .multilineTextAlignment(.leading)
            Spacer()
        }
    }
}

private struct CreateGroupSection: View {
    var body: some View {
        VStack(spacing: 20) {
            Text("모임을 생성하고\n넌지시 만남을 제안해보세요.")
                .font(.system(size: 16))
                .multilineTextAlignment(.center)
                .foregroundColor(.gray)
            
            NavigationLink(destination: LoginView()) {
                HStack(spacing: 4) {
                    Text("모임 생성하기")
                        .font(.system(size: 14))
                    Image(systemName: "plus")
                        .resizable()
                        .frame(width: 12, height: 12)
                }
                .padding(.vertical, 8)
                .padding(.horizontal, 10)
                .background(
                    RoundedRectangle(cornerRadius: 100)
                        .fill(.gray)
                )
                .foregroundColor(.black)
            }
        }
    }
}

struct CreateGroupButton: View {
    var action: () -> Void
    var body: some View {
        Button(action: action) {
            HStack(spacing: 4) {
                Image(systemName: "plus")
                Text("모임 생성하기")
            }
            .padding(.vertical, 10)
            .padding(.horizontal, 20)
            .overlay(
                RoundedRectangle(cornerRadius: 20)
                    .stroke(Color.gray, lineWidth: 1)
            )
        }
        .foregroundColor(.black)
    }
}

struct HomeBackground: View {
    var body: some View {
        GeometryReader { geometry in
            Image("default_home_background")
                .resizable()
                .scaledToFill()
                .frame(width: geometry.size.width * 2, height: geometry.size.height * 1.2)
                .offset(x: -geometry.size.width * 0.55)
                .ignoresSafeArea()
        }
    }
}

struct JoinGroupSection: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            VStack(spacing: 24) {
                HStack(spacing: 4) {
                    Image(systemName: "plus")
                    Text("모임 생성하기")
                        .font(.system(size: 14))
                }
                Rectangle()
                    .frame(height: 1)
                    .foregroundColor(.white)
                
                TUKArrowCell(action: {}) {
                    VStack(alignment: .leading, spacing: 2) {
                        Text("다음 만남은 계획대로 되지 않아")
                        Text("마지막 연락 3달 전")
                            .font(.system(size: 12))
                            .foregroundColor(.gray)
                    }
                }
            }
        }
        .padding(.vertical, 24)
        .padding(.horizontal, 20)
        .background(Color.white.opacity(0.34))
        .cornerRadius(20)
        .shadow(color: Color.black.opacity(0.15), radius: 30, x: 0, y: 15)
    }
}

#Preview {
    HomeView()
}
