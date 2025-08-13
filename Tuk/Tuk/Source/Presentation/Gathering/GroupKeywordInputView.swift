//
//  GroupKeywordInputView.swift
//  Tuk
//
//  Created by 김수민 on 7/25/25.
//

import SwiftUI

struct GroupKeywordInputView: View {
    @EnvironmentObject private var router: NavigationRouter
    @ObservedObject var viewModel: GroupKeywordInputViewModel
    @State private var lastPathCount: Int = 0

    init() {
        let container = AppDIContainer.shared
        self._viewModel = ObservedObject(wrappedValue: container.resolve())
    }

    var body: some View {
        VStack(spacing: 0) {
            TUKNavigationCancelBar(
                cancelActionType: .popToRoot,
                onPopToRoot: {
                    viewModel.gathering = GatheringCreateRequestDTO(
                        gatheringName: "",
                        gatheringIntervalDays: 0,
                        tagIds: []
                    )
                }
            )
            
            TUKTitleSectionView(title: "마지막으로\n모임에 대해 알려주세요",
                                    subtitle: "만남을 가지면 주로 무엇을 하나요?")
            .padding(.top, 10)
            
            ForEach(Array(viewModel.categoryTags.enumerated()), id: \.1.categoryName) { idx, category in
                KeywordListView(
                    title: category.categoryName,
                    options: category.tags,
                    selectedTagIds: binding(for: category.categoryName)
                )
                .padding(.top, 30)
            }
            
            Spacer()
            
            HStack(spacing: 5) {
                TUKButton(strokeColor: Color(.systemGray3), cornerRadius: 15, action: {
                    router.pop()
                }) {
                    Text("이전")
                        .foregroundColor(.black)
                        .font(.pretendard(.medium, size: 16))
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                }
                
                TUKButton(backgroundColor: Color("PrimaryColor"), cornerRadius: 15, action: {
                    Task {
                        let allSelectedTagIds = viewModel.selectedTagIdsByCategory
                                    .values
                                    .flatMap { $0 }    
                        viewModel.gathering.tagIds = allSelectedTagIds
                        await viewModel.createGathering()
                        router.popToRoot()
                    }
                }) {
                    Text("생성하기")
                        .foregroundColor(.white)
                        .font(.pretendard(.medium, size: 16))
                        .frame(maxWidth: .infinity)
                        .padding(.vertical,16)
                }
            }
            .padding(.bottom, 16)
        }
        .padding(.horizontal, 20)
        .onAppear {
            Task {
                await viewModel.fetchCategoryTags()
            }
            lastPathCount = router.path.count
        }
        .onDisappear(perform: {
            if router.path.count < lastPathCount {
                viewModel.selectedTagIdsByCategory.removeAll()
                viewModel.categoryTags.removeAll()
            }
        })
    }
    
    private func binding(for key: String) -> Binding<Set<Int>> {
        Binding(
            get: { viewModel.selectedTagIdsByCategory[key, default: []] },
            set: { viewModel.selectedTagIdsByCategory[key] = $0 }
        )
    }
}

#Preview {
    GroupKeywordInputView()
}
