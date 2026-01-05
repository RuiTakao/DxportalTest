//
//  AppDelegate.swift
//  DxportalTest
//
//  Created by 木村卓央 on 2026/01/05.
//

import SwiftUI
import Firebase

class AppDelegate: UIResponder, UIApplicationDelegate {
    
    func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
    ) -> Bool {
        FirebaseApp.configure()
        
        return true
    }
}
