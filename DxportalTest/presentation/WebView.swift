//
//  WebView.swift
//  DxportalTest
//
//  Created by 木村卓央 on 2026/01/05.
//

import FirebaseFirestore
import SwiftUI
import WebKit

struct WebView: UIViewRepresentable {
    let url: URL
    let deviceId: String
    let favoriteUrls: [String]

    func makeCoordinator() -> Coordinator {
        Coordinator(deviceId: deviceId, url: url)
    }

    func makeUIView(context: Context) -> WKWebView {
        // WebViewの設定の定義
        let config = WKWebViewConfiguration()

        // アプリにデータを送るハンドラの注入
        let userController = WKUserContentController()
        userController.add(context.coordinator, name: "saveFavoriteArticle")
        config.userContentController = userController

        // WebViewに注入するJSコードの定義
        let script = WKUserScript(
            source: "window.__APP_WEBVIEW__ = true;",
            injectionTime: .atDocumentStart,
            forMainFrameOnly: true
        )
        // WebViewにJSコードの注入
        config.userContentController.addUserScript(script)

        // Firebaseに保存されているURLを一つずつ確認し、一致しているURLがあればお気に入り登録済みとみなし、登録済み判定コードを注入する
        favoriteUrls.forEach { favoriteUrl in
            if url.absoluteString == favoriteUrl {
                let isFavoriteArticleOnScript = WKUserScript(
                    source: "window.__IS_FAVORITE_ARTICLE_ON__ = true;",
                    injectionTime: .atDocumentStart,
                    forMainFrameOnly: true
                )
                config.userContentController.addUserScript(
                    isFavoriteArticleOnScript)
            }
        }

        let webView = WKWebView(frame: .zero, configuration: config)

        webView.load(URLRequest(url: url))

        return webView
    }

    func updateUIView(_ webView: WKWebView, context: Context) {}

    final class Coordinator: NSObject,
        WKNavigationDelegate,
        WKScriptMessageHandler
    {
        let deviceId: String
        let url: URL

        init(deviceId: String, url: URL) {
            self.deviceId = deviceId
            self.url = url
        }

        func userContentController(
            _ userContentController: WKUserContentController,
            didReceive message: WKScriptMessage
        ) {
            let db = Firestore.firestore()

            // ハンドラがsaveFavoriteArticleではなかった場合
            guard message.name == "saveFavoriteArticle" else { return }

            // Webからのデータ取得
            guard let dict = message.body as? [String: Any] else { return }

            // データを一つずつ取得
            guard
                let imageUrl = dict["imageUrl"] as? String,
                let title = dict["title"] as? String,
                let url = dict["url"] as? String
            else { return }

            // Firebaseに送る形に整える
            let data: [String: Any] = [
                "imageUrl": imageUrl,
                "title": title,
                "url": url,
                "deviceId": deviceId,
            ]

            // Firebaseに送信
            db.collection("favoriteArticles").addDocument(data: data) { error in
                if let error = error {
                    print(
                        "WebView userContentController db.collection error:",
                        error)
                } else {
                    print(
                        "WebView userContentController db.collection success",
                        data)
                }
            }
        }
    }
}
