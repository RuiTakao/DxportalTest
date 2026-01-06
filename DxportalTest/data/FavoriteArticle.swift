//
//  FavoriteArticle.swift
//  DxportalTest
//
//  Created by 木村卓央 on 2026/01/05.
//

import FirebaseFirestore
import Foundation

struct FavoriteArticle: Identifiable {
    let id: String
    let imageUrl: String
    let title: String
    let url: String

    init?(doc: QueryDocumentSnapshot) {
        let data = doc.data()

        guard
            let imageUrl = data["imageUrl"] as? String,
            let title = data["title"] as? String,
            let url = data["url"] as? String
        else { return nil }

        self.id = doc.documentID
        self.imageUrl = imageUrl
        self.title = title
        self.url = url
    }
}
