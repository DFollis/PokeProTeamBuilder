//
//  PokeProTeamBuilderApp.swift
//  PokeProTeamBuilder
//
//  Created by Dylan Follis on 4/9/26.
//

import SwiftUI

@main
struct PokeProTeamBuilderApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView(model: ContentViewModel())
        }
    }
}
