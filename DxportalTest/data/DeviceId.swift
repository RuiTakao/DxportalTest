//
//  DeviceId.swift
//  DxportalTest
//
//  Created by 木村卓央 on 2026/01/05.
//

import Foundation
import Security

struct DeviceId {
    private static let service = "device-id"
    private static let account = "dxportal-account"

    // 端末ID取得
    static func get() -> String {
        // 既存があれば返す
        if let id = load() {
            return id
        }

        // 無ければ生成して保存
        let id = UUID().uuidString
        save(id)
        return id
    }

    // 端末ID読み込み
    private static func load() -> String? {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: account,
            kSecReturnData as String: true,
        ]

        var item: CFTypeRef?
        guard
            SecItemCopyMatching(query as CFDictionary, &item) == errSecSuccess,
            let data = item as? Data,
            let id = String(data: data, encoding: .utf8)
        else {
            return nil
        }

        return id
    }

    // 端末ID書き込み
    private static func save(_ id: String) {
        let data = id.data(using: .utf8)!

        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: account,
        ]

        SecItemDelete(query as CFDictionary)

        let add: [String: Any] = query.merging([
            kSecValueData as String: data
        ]) { $1 }

        SecItemAdd(add as CFDictionary, nil)
    }
}
