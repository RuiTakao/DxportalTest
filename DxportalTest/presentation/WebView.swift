//
//  WebView.swift
//  DxportalTest
//
//  Created by 木村卓央 on 2026/01/05.
//

import SwiftUI
import WebKit

struct WebView: UIViewRepresentable {
    let url: URL
    let deviceId: String

    func makeCoordinator() -> Coordinator {
        Coordinator(deviceId: deviceId)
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

        let webView = WKWebView(frame: .zero, configuration: config)
        webView.load(URLRequest(url: url))
        return webView
    }

    func updateUIView(_ webView: WKWebView, context: Context) {

    }

    final class Coordinator: NSObject,
        WKNavigationDelegate,
        WKScriptMessageHandler
    {
        let deviceId: String
        
        init(deviceId: String) {
            self.deviceId = deviceId
        }
        
        func userContentController(
            _ userContentController: WKUserContentController,
            didReceive message: WKScriptMessage
        ) {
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

            print("imageUrl", imageUrl)
            print("title", title)
            print("url", url)
            print("deviceId", deviceId)
        }
    }
}
