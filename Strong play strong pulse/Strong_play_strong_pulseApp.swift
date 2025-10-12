//
//  Strong_play_strong_pulseApp.swift
//  Strong play strong pulse

import SwiftUI

@main
struct Strong_play_strong_pulseApp: App {
    @UIApplicationDelegateAdaptor(StrongPlayAppDelegate.self) private var appDelegate
    var body: some Scene {
        WindowGroup {
            StrongPlayGameInitialView()
        }
    }
}
