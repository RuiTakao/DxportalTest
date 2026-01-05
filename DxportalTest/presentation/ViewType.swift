//
//  ViewType.swift
//  DxportalTest
//
//  Created by 木村卓央 on 2026/01/05.
//

import Foundation

/**
 Viewの状態を管理するenumクラス
 */
enum ViewType: Equatable {
    case home(url: URL)
    case favoriteArticleList
}
