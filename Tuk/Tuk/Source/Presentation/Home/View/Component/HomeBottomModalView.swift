//
//  HomeBottomModalView.swift
//  Tuk
//
//  Created by 김수민 on 8/1/25.
//

import SwiftUI

enum ModalHeight {
    case low
    case middle
    case high
    
    func offsetY(for totalHeight: CGFloat) -> CGFloat {
        switch self {
        case .low:
            return totalHeight * 0.9
        case .middle:
            return totalHeight * 0.25
        case .high:
            return totalHeight * 0.1
        }
    }
}

struct HomeBottomModalView: View {
    @ObservedObject var invitationViewModel: InvitationViewModel
    @Binding var modalHeight: ModalHeight

    var body: some View {
        VStack(spacing: 0) {
            Capsule()
                .frame(width: 35, height: 4)
                .foregroundColor(.gray.opacity(0.5))
                .padding(.top, 11)
            
//            Group {
                if (modalHeight == .low) {
                    VStack(spacing: 0) {
                        Spacer().frame(height:  UIScreen.main.bounds.height / 40)
                        
                        Text("툭, 찔러만 봐")
                            .font(.notoSerifKR(.regular, size: 14))
                        
                        Spacer()
                    }
                    .animation(nil, value: modalHeight)
                } else {
                    Spacer().frame(height:  UIScreen.main.bounds.height / 17)
                    ModalContentView(viewModel: invitationViewModel, modalHeight: $modalHeight)
                        .animation(nil, value: modalHeight)
                }
//            }
//            .animation(nil, value: modalHeight) 
        }
        .frame(maxWidth: .infinity)
        .background(Color(.systemGray6))
        .cornerRadius(20)
        .shadow(color: Color.black.opacity(0.2), radius: 40, x: 0, y: -5)
    }
}

struct ModalContentView: View {
    @EnvironmentObject private var router: NavigationRouter
    @ObservedObject var viewModel: InvitationViewModel
    @EnvironmentObject var session: SessionManager
    @Binding var modalHeight: ModalHeight

    let whenList = [
        "새벽 4시쯤",
        "노을 질 때",
        "한가한 오후",
        "기분 좋을 때",
        "퇴근 후",
        "심심한 밤",
        "쓸쓸한 저녁",
        "비 오는 날",
        "약속 없을 때",
        "주말 저녁",
        "하루 끝나고",
        "잠들기 전에",
        "눈 뜨자마자",
        "첫눈 오는 날",
        "월급 받은 날",
        "야근 끝나고",
        "시험 끝나고",
        "고민 많을 때",
        "토요일 오후",
        "휴가 시작날"
    ]
    let whereList = [
        "제주도 여행가서",
        "한강에서",
        "집에서",
        "카페 옥상에서",
        "강릉 바다 앞에서",
        "차 안에서",
        "놀이터 벤치에서",
        "루프탑에서",
        "캠핑장 불멍하며",
        "동네 뒷산에서",
        "전시회 끝나고",
        "시장 골목 어귀에서",
        "펜션 테라스에서",
        "도쿄 골목길에서",
        "호수 옆 벤치에서",
        "우리 집 마당에서",
        "클럽 앞 노점에서",
        "빈티지숍 앞에서",
        "도서관 구석자리에서",
        "비 오는 거리에서"
    ]
    let whatList = [
        "전생 얘기 나누기",
        "연애 썰 풀기",
        "보드게임 한 판",
        "떡볶이 뽀개기",
        "소주 한 잔",
        "고민 털어놓기",
        "사진 찍어주기",
        "추억 공유하기",
        "밥 먹고 수다",
        "엽떡 같이 먹기",
        "노래방 가기",
        "드라이브하기",
        "밤하늘 보기",
        "운세 보기",
        "카페인 수혈",
        "시 쓰기 대결",
        "그림 그리기",
        "엎드려 울기",
        "조용히 걷기",
        "괜히 만나기"
    ]
    

    @State private var whenIndex = 0
    @State private var whereIndex = 0
    @State private var whatIndex = 0

    var body: some View {
        VStack(spacing: 20) {
            Text("연락이 뜸해진 우리")
                .font(.notoSerifKR(.regular, size: 16))
            Button(action: {
                whereIndex = (whereIndex + 1) % whereList.count
                viewModel.suggestion.whereText = whereList[whereIndex]
            }) {
                HStack(spacing: 5) {
                    Image(systemName: "arrow.clockwise")
                        .foregroundColor(.black)
                        .frame(width: 20, height: 20)
                    Text(viewModel.suggestion.whereText)
                        .font(.notoSerifKR(.bold, size: 16))
                        .foregroundColor(.black)
                }
                .padding(.horizontal, 28.5)
                .padding(.vertical, 15)
            }
            .background(Color.gray.opacity(0.1))
            .cornerRadius(10)

            Button(action: {
                whenIndex = (whenIndex + 1) % whenList.count
                viewModel.suggestion.whenText = whenList[whenIndex]
            }) {
                HStack(spacing: 5) {
                    Image(systemName: "arrow.clockwise")
                        .foregroundColor(.black)
                        .frame(width: 20, height: 20)
                    Text(viewModel.suggestion.whenText)
                        .font(.notoSerifKR(.bold, size: 16))
                        .foregroundColor(.black)
                }
                .padding(.horizontal, 28.5)
                .padding(.vertical, 15)
            }
            .background(Color.gray.opacity(0.1))
            .cornerRadius(10)
            
        
            Button(action: {
                whatIndex = (whatIndex + 1) % whatList.count
                viewModel.suggestion.whatText = whatList[whatIndex]
            }) {
                HStack(spacing: 5) {
                    Image(systemName: "arrow.clockwise")
                        .foregroundColor(.black)
                        .frame(width: 20, height: 20)

                    Text(viewModel.suggestion.whatText)
                        .font(.notoSerifKR(.bold, size: 16))
                        .foregroundColor(.black)
                }
                .padding(.horizontal, 28.5)
                .padding(.vertical, 15)
            }
            .background(Color.gray.opacity(0.1))
            .cornerRadius(10)
            .animation(.easeInOut(duration: 0.2), value: whenIndex)

            Text("어때")
                .font(.notoSerifKR(.regular, size: 16))

            Spacer().frame(height:  UIScreen.main.bounds.height / 10)

            TUKPrimaryButton(text: "툭, 찔러만 봐", action: {
                if !session.isLoggedIn {
                    router.push(.login)
                    return
                }
                
                if viewModel.gatherings.isEmpty {
                    // gatherings가 비어 있으면 Alert 띄우기
                    viewModel.showAlert = true
                    return
                }

                // 정상 로직
                viewModel.suggestion = .init(
                    whenText: whenList[whenIndex],
                    whereText: whereList[whereIndex],
                    whatText: whatList[whatIndex]
                )
                router.push(.invitationCreator)
            })
            .padding(.bottom, 41)
            Spacer()
        }
        .onAppear {
            whenIndex = whenList.firstIndex(of: viewModel.suggestion.whenText) ?? 0
            whereIndex = whereList.firstIndex(of: viewModel.suggestion.whereText) ?? 0
            whatIndex = whatList.firstIndex(of: viewModel.suggestion.whatText) ?? 0
            
            viewModel.suggestion.whenText = whenList[whenIndex]
            viewModel.suggestion.whereText = whereList[whereIndex]
            viewModel.suggestion.whatText = whatList[whatIndex]
            
        }
    }
}


//#Preview {
//    @Previewable @State var modalHeight: ModalHeight = .middle
//    HomeBottomModalView(modalHeight: $modalHeight)
//}
