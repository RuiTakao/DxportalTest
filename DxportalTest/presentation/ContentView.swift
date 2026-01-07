//
//  ContentView.swift
//  DxportalTest
//
//  Created by 木村卓央 on 2026/01/05.
//

import SwiftUI
import FirebaseFirestore

struct ContentView: View {

    // 端末ID取得
    let deviceId = DeviceId.get()
    
    @State private var favoriteUrls: [String] = []

    // DXportalのトップページのURL
    static let topPageUrl = URL(string: "http://127.0.0.1:80/")!

    // 表示されているViewの状態
    @State var currentView: ViewType = .home(url: ContentView.topPageUrl)

    var body: some View {
        NavigationStack {
            ZStack {
                switch currentView {
                case .home(let url):
                    WebView(
                        url: url,
                        deviceId: deviceId,
                        favoriteUrls: favoriteUrls
                    ).ignoresSafeArea()
                        .task {
                            let db = Firestore.firestore()
                            db.collection("favoriteArticles")
                                .whereField(
                                    "deviceId", isEqualTo: DeviceId.get()
                                )
                                .getDocuments { snapshot, _ in
                                    guard let documents = snapshot?.documents
                                    else { return }
                                    favoriteUrls = documents.compactMap {
                                        FavoriteArticle(doc: $0)?.url
                                    }
                                }
                        }
                case .favoriteArticleList:
                    FavoriteArticleListView(currentView: $currentView)
                }
            }
            .toolbar { BottomBar(currentView: $currentView) }
        }
    }
}
