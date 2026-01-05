//
//  ContentView.swift
//  DxportalTest
//
//  Created by 木村卓央 on 2026/01/05.
//

import SwiftUI

struct ContentView: View {
    
    // 端末ID取得
    let deviceId = DeviceId.get()
    
    // DXportalのトップページのURL
    static let topPageUrl = URL(string: "http://127.0.0.1:80/")!
    
    // 表示されているViewの状態
    @State var currentView: ViewType = .home(url: ContentView.topPageUrl)
    
    var body: some View {
        NavigationStack {
            ZStack {
                switch currentView {
                case .home:
                    WebView(url: ContentView.topPageUrl, deviceId: deviceId).ignoresSafeArea()
                case .favoriteArticleList:
                    FavoriteArticleListView()
                }
            }
            .toolbar { BottomBar(currentView: $currentView) }
        }
    }
}
