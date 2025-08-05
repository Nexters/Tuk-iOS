//
//  MyPageView.swift
//  Tuk
//
//  Created by 김수민 on 8/5/25.
//

import SwiftUI

struct MyPageView: View {
    var body: some View {
        VStack(spacing: 0) {
            TUKNavigationBackBar(title: "마이 페이지")
            VStack(spacing: 8) {
                MyInfoSection()
                    .background(.white)
                AppInfoSection()
                    .background(.white)
                LogoutSection()
                    .background(.white)
            }
            .background(Color(.systemGray6))
        }
    }
}

private struct MyInfoSection: View {
    @EnvironmentObject private var router: NavigationRouter

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text("내 정보 관리")
                .font(.pretendard(.regular, size: 14))
                .foregroundColor(.gray)

            TUKArrowCell(action: {router.push(.nameSetting)}, iconSize: 20) {
                HStack() {
                    Text("이름 설정")
                        .font(.pretendard(.regular, size: 16))
                        .foregroundColor(.black)
                    Spacer()
                }
                .padding(.vertical, 21)
            }
            
            TUKArrowCell(action: {router.push(.notificationSetting)}, iconSize: 20) {
                HStack() {
                    Text("알림 설정")
                        .font(.pretendard(.regular, size: 16))
                        .foregroundColor(.black)
                    Spacer()
                }
                .padding(.vertical, 21)
            }
        }
        .padding(.vertical, 10)
        .padding(.horizontal, 20)
    }
}

private struct AppInfoSection: View {
    @EnvironmentObject private var router: NavigationRouter

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text("ABOUT TUK")
                .font(.pretendard(.regular, size: 14))
                .foregroundColor(.gray)

            TUKArrowCell(action: {}) {
                HStack(spacing: 5) {
                    Text("앱 버전")
                        .font(.pretendard(.regular, size: 16))
                        .foregroundColor(.black)
                    Text("1.2.0")
                        .font(.pretendard(.regular, size: 16))
                        .foregroundColor(Color(.systemGray3))
                    Spacer()
                    Text("업데이트 하기")
                        .font(.pretendard(.regular, size: 14))
                        .foregroundColor(.gray)
                }
                .padding(.vertical, 21)
            }
            
            TUKArrowCell(action: {
                router.push(.termsOfService)
            }, iconSize: 20) {
                HStack() {
                    Text("서비스 이용 약관")
                        .font(.pretendard(.regular, size: 16))
                        .foregroundColor(.black)
                    Spacer()
                }
                .padding(.vertical, 21)
            }
            
            TUKArrowCell(action: {
                router.push(.privacyPolicy)
            }, iconSize: 20) {
                HStack() {
                    Text("개인 정보 처리 방침")
                        .font(.pretendard(.regular, size: 16))
                        .foregroundColor(.black)
                    Spacer()
                }
                .padding(.vertical, 21)
            }
        }
        .padding(.vertical, 10)
        .padding(.horizontal, 20)
    }
}

private struct LogoutSection: View {
    var body: some View {
        VStack() {
            TUKArrowCell(action: {}, iconSize: 20) {
                HStack() {
                    Text("로그아웃")
                        .font(.pretendard(.regular, size: 16))
                        .foregroundColor(.black)
                    Spacer()
                }
                .padding(.vertical, 21)
            }

            Spacer()
            
            Button(action: {}) {
                Text("탈퇴하기")
                    .font(.pretendard(.regular, size: 14))
                    .foregroundColor(.gray)
            }
        }
        .padding(.vertical, 10)
        .padding(.horizontal, 20)
    }
}

#Preview {
    MyPageView()
}
