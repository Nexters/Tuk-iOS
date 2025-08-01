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
    @Binding var modalHeight: ModalHeight

    var body: some View {
        VStack(spacing: 0) {
            Capsule()
                .frame(width: 35, height: 4)
                .foregroundColor(.gray.opacity(0.5))
                .padding(.top, 11)
            
            Group {
                if (modalHeight == .low) {
                    VStack(spacing: 0) {
                        Spacer().frame(height:  UIScreen.main.bounds.height / 40)
                        
                        Text("툭, 찔러만 봐")
                            .font(.system(size: 14))
                        
                        Spacer()
                    }
                } else {
                    Spacer().frame(height:  UIScreen.main.bounds.height / 17)
                    ModalContentView()
                }
            }
            .animation(nil, value: modalHeight) 
        }
        .frame(maxWidth: .infinity)
        .background(Color(.systemGray6))
        .cornerRadius(20)
        .shadow(color: Color.black.opacity(0.2), radius: 40, x: 0, y: -5)
    }
}

struct ModalContentView: View {
    @State private var items = ["제주도 여행가서", "새벽 4시까지", "전생 이야기 나누기"]
    @State private var editingIndex: Int? = nil

    var body: some View {
        VStack(spacing: 20) {
            Text("연락이 뜸해진 우리")
                .font(.system(size: 16))

            ForEach(items.indices, id: \.self) { index in
                if editingIndex == index {
                    TextField("직접 입력", text: $items[index])
                        .fixedSize(horizontal: true, vertical: false)
                        .padding(.horizontal, 31.5)
                        .padding(.vertical, 15)
                        .background(.white)
                        .cornerRadius(10)
                        .overlay(
                            RoundedRectangle(cornerRadius: 10).stroke(Color.gray.opacity(0.5), lineWidth: 1)
                        )
                        .cornerRadius(10)
                } else {
                    ZStack(alignment: .topTrailing) {
                        HStack(spacing: 5) {
                            Button(action: {}) {
                                Image(systemName: "arrow.clockwise")
                                    .foregroundColor(.black)
                                    .frame(width: 20, height: 20)
                            }
                            
                            
                            Text(items[index])
                                .foregroundColor(.black)
                        }
                        .padding(.horizontal, 28.5)
                        .padding(.vertical, 15)
                        .background(Color.gray.opacity(0.1))
                        .cornerRadius(10)
                        
                        Button(action: {
                            editingIndex = editingIndex == index ? nil : index
                        }) {
                            Image("ic_pencil_circle_fill")
                                .frame(width: 24, height: 24)
                        }
                        .offset(x: 8, y: -8)
                    }
                }
            }

            Text("어때")
                .font(.system(size: 16))
            
            Spacer().frame(height:  UIScreen.main.bounds.height / 10)
            
            HStack(spacing: 4) {
                Text("툭, 찔러만 봐")
                    .font(.system(size: 14))
                    .foregroundColor(.white)
                Image(systemName: "arrow.right.circle.fill")
                    .foregroundColor(.white)
                    .frame(width: 16, height: 16)
            }
            .padding(.vertical, 8)
            .padding(.horizontal, 10)
            .background(
                Color("PrimaryColor")
            )
            .cornerRadius(100)
            .padding(.bottom, 41)
            
            Spacer()
        }
    }
}

#Preview {
    @Previewable @State var modalHeight: ModalHeight = .middle
    HomeBottomModalView(modalHeight: $modalHeight)
}
