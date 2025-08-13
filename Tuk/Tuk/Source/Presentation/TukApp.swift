//
//  TukApp.swift
//  Tuk
//
//  Created by 김수민 on 7/19/25.
//

import SwiftUI

@main
struct TukApp: App {
    @StateObject var router = NavigationRouter()
    @StateObject var session = SessionManager()

    var body: some Scene {
        WindowGroup {
            NavigationStack(path: $router.path) {
                HomeView()
                    .navigationDestination(for: Route.self) { $0.view }
            }
            .environmentObject(router)
            .environmentObject(session)
        }
    }
}
