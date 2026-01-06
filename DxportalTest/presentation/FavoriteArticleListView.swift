//
//  FavoriteArticleListView.swift
//  DxportalTest
//
//  Created by 木村卓央 on 2026/01/05.
//

import FirebaseFirestore
import SwiftUI

struct FavoriteArticleListView: View {
    // お気に入り記事リスト
    @State private var favoriteArticles: [FavoriteArticle] = []

    // Viewの状態
    @Binding var currentView: ViewType

    var body: some View {
        NavigationStack {
            List(favoriteArticles) { favoriteArticle in
                Button {
                    print("FavoriteArticleListView", favoriteArticle.url)
                    currentView = .home(url: URL(string: favoriteArticle.url)!)
                } label: {
                    HStack {
                        AsyncImage(
                            url: URL(string: favoriteArticle.imageUrl)
                        ) { phase in
                            switch phase {
                            case .empty:
                                ProgressView()
                            case .success(let image):
                                image.resizable().scaledToFit()
                            case .failure:
                                Image(systemName: "photo")
                            @unknown default:
                                EmptyView()
                            }
                        }
                        .frame(width: 100, height: 50)
                        Text(favoriteArticle.title)
                    }
                }
            }
        }
        .onAppear {
            fetchFavoriteArticles()
        }
    }

    private func fetchFavoriteArticles() {
        let db = Firestore.firestore()

        db.collection("articles")
            .whereField("deviceId", isEqualTo: DeviceId.get())
            .getDocuments { snapshot, error in
                guard let documents = snapshot?.documents else {
                    favoriteArticles = []
                    return
                }

                favoriteArticles = documents.compactMap {
                    FavoriteArticle(doc: $0)
                }
            }
    }
}
