//
//  LastMeetingInputView.swift
//  Tuk
//
//  Created by 김수민 on 7/25/25.
//

import SwiftUI

struct LastMeetingInputView: View {
    var body: some View {
        VStack(spacing: 0) {
            NavigationBackButton()
            
            CreateGroupTitleSection(title: "우리들의\n마지막 만남은?", subtitle: "시간은 생각보다 빨리 지나가버리죠")
                .padding(.top, 10)
                .padding(.horizontal, 20)
            
            Spacer().frame(height: 48)
            
            TUKButton(strokeColor: Color(.systemGray3), cornerRadius: 15, action: {
                
            }, content: {
                HStack() {
                    Text("한달 전쯤")
                        .foregroundColor(.black)
                    Spacer()
                    Image("ic_arrow_down")
                        .resizable()
                        .frame(width: 18, height: 18)
                }
                .padding(.horizontal, 20)
                .padding(.vertical, 18)
            })
            .padding(.horizontal, 20)
            
            Spacer()
            
            HStack(spacing: 5) {
                TUKButton(strokeColor: Color(.systemGray3), cornerRadius: 15, action: {
                    
                }) {
                    Text("이전")
                        .foregroundColor(.black)
                        .font(.system(size: 16))
                        .frame(maxWidth: .infinity)
                        .padding(.vertical,16)
                }
                
                TUKButton(backgroundColor: .black, cornerRadius: 15, action: {
                    
                }) {
                    Text("다음")
                        .foregroundColor(.white)
                        .font(.system(size: 16))
                        .frame(maxWidth: .infinity)
                        .padding(.vertical,16)
                }
            }
            .padding(.bottom, 16)
            .padding(.horizontal, 20)
            
            SkipButton()
                .padding(.bottom, 16)
                .padding(.horizontal, 20)
        }
    }
}

#Preview {
    LastMeetingInputView()
}
