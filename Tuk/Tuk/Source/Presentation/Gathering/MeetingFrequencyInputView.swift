//
//  MeetingFrequencyInputView.swift
//  Tuk
//
//  Created by 김수민 on 7/25/25.
//

import SwiftUI

enum FormMode {
    case create
    case edit
}

struct MeetingFrequencyInputView: View {
    public let mode: FormMode
    private let frequencyValues = [30, 60, 90, 180]

    @EnvironmentObject private var router: NavigationRouter
    @State var selectedIndex: Int? = nil
    @ObservedObject var viewModel: GroupKeywordInputViewModel
    @ObservedObject var groupDetailviewModel: GroupDetailViewModel

    init(mode: FormMode) {
        self.mode = mode
        let container = AppDIContainer.shared
        self._viewModel = ObservedObject(wrappedValue: container.resolve())
        self._groupDetailviewModel = ObservedObject(wrappedValue: container.resolve())
    }
    
    var body: some View {
        VStack() {
            TUKNavigationCancelBar(
                cancelActionType: mode == .create ? .popToRoot : .pop,
                onPop: {viewModel.gathering = GatheringCreateRequestDTO(gatheringName: "", gatheringIntervalDays: 0, tagIds: [])}
            )

            TUKTitleSectionView(title: "앞으로 얼마나\n자주 만나면 좋을까요?", subtitle: "부담 없는 주기가 제일 오래가요")
                .padding(.top, 10)
            
            Spacer().frame(height: 48)
            
            FrequencyListView(selectedIndex: $selectedIndex)
            .onChange(of: selectedIndex) { newIndex in
                if let idx = newIndex {
                    viewModel.gathering.gatheringIntervalDays = frequencyValues[idx]
                }
            }

            Spacer()
            
            HStack(spacing: 5) {
                switch mode {
                case .create:
                    TUKButton(strokeColor: Color(.systemGray3), cornerRadius: 15, action: {
                        router.pop()
                    }) {
                        Text("이전")
                            .foregroundColor(.black)
                            .font(.pretendard(.medium, size: 16))
                            .frame(maxWidth: .infinity)
                            .padding(.vertical,16)
                    }
                case .edit:
                    Spacer()
                }

                let isNotClicked = selectedIndex == nil
                let buttonColor = isNotClicked ? Color(.systemGray4) : Color("PrimaryColor")
                
                switch mode {
                case .create:
                    TUKButton(backgroundColor: buttonColor, cornerRadius: 15,
                              action: {router.push(.groupKeywordInput)}) {
                        Text("다음")
                            .foregroundColor(.white)
                            .font(.pretendard(.medium, size: 16))
                            .font(.system(size: 16))
                            .frame(maxWidth: .infinity)
                            .padding(.vertical,16)
                    }
                    .disabled(isNotClicked)
                case .edit:
                    TUKButton(backgroundColor: buttonColor, cornerRadius: 15,
                              action: {
                        Task {
                            await groupDetailviewModel.updateGathering(intervalDays: frequencyValues[selectedIndex ?? 0])
                            router.pop()
                        }
                    }) {
                        Text("저장하기")
                            .foregroundColor(.white)
                            .font(.pretendard(.medium, size: 16))
                            .font(.system(size: 16))
                            .frame(maxWidth: .infinity)
                            .padding(.vertical,16)
                    }
                    .disabled(isNotClicked)
                }
            }
            .padding(.bottom, 16)
        }
        .padding(.horizontal, 20)
        .onDisappear(perform: {
            viewModel.gathering.gatheringIntervalDays = 0
            print("주기 뷰 사라짐")
        })
    }
}

private struct Option {
    let title: String
    let subtitle: String
}

private struct FrequencyListView: View {
    let options: [Option] = [
        Option(title: "한달", subtitle: "매월 만남"),
        Option(title: "2개월", subtitle: "2개월 마다 만남"),
        Option(title: "3개월", subtitle: "분기별 만남"),
        Option(title: "6개월", subtitle: "6개월 마다 만남"),
    ]

    @Binding var selectedIndex: Int?

    var body: some View {
        VStack(spacing: 15) {
            ForEach(options.indices, id: \.self) { index in
                Button {
                    selectedIndex = index
                    print("선택된 인덱스: \(index)")
                } label: {
                    FrequencyListCell(option: options[index], isSelected: selectedIndex == index)
                }
                if index != options.indices.last {
                    Divider()
                }
            }
        }
    }
}

private struct FrequencyListCell: View {
    let option: Option
    let isSelected: Bool

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 2) {
                Text(option.title)
                    .font(.pretendard(.medium, size: 14))
                    .foregroundColor(.black)
                
                Text(option.subtitle)
                    .font(.pretendard(.regular, size: 14))
                    .foregroundColor(.gray)
            }

            Spacer()

            Image(systemName: isSelected ? "circle.inset.filled" : "circle")
                .foregroundColor(.gray)
                .font(.system(size: 24))
        }
    }
}

#Preview {
    MeetingFrequencyInputView(mode: .create)
}
