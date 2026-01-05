//
//  BottomBar.swift
//  DxportalTest
//
//  Created by 木村卓央 on 2026/01/05.
//

import SwiftUI

struct BottomBar: ToolbarContent {
    
    // ContentViewから受け取ったView
    @Binding var currentView: ViewType

    var body: some ToolbarContent {
        
        // DXportalのWebView表示
        ToolbarItem(placement: .status) {
            let isSelected = isSelected(
                currentView: currentView,
                targetView: .home(url: ContentView.topPageUrl)
            )

            Button {
                currentView = .home(url: ContentView.topPageUrl)
            } label: {
                Text("DXportal")
                    .foregroundColor(isSelected ? Color.gray : Color.blue)
            }
            .disabled(isSelected)
        }

        // お気に入りリストの表示
        ToolbarItem(placement: .bottomBar) {
            let isSelected = isSelected(
                currentView: currentView,
                targetView: .favoriteArticleList
            )

            Button {
                currentView = .favoriteArticleList
            } label: {
                Text("お気に入り")
                    .foregroundColor(isSelected ? Color.gray : Color.blue)
            }
            .disabled(isSelected)
        }
    }
}

/**
 ボトムバーの選択の判定
 */
private func isSelected(currentView: ViewType, targetView: ViewType) -> Bool {
    switch (currentView, targetView) {
    case (.home, .home), (.favoriteArticleList, .favoriteArticleList):
        return true
    default:
        return false
    }
}
