//
//  IntercomTestApp.swift
//  IntercomTest
//

import UIKit
import Intercom

@main
class AppDelegate: UIResponder, UIApplicationDelegate {
    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        if let apiKey = ProcessInfo.processInfo.environment["INTERCOM_API_KEY"],
            let appId = ProcessInfo.processInfo.environment["INTERCOM_APP_ID"] {
            Intercom.setApiKey(apiKey, forAppId: appId)
        }
        Intercom.setLauncherVisible(true)
        Intercom.loginUnidentifiedUser()
        return true
    }
}
