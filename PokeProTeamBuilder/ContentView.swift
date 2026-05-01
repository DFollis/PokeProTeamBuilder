//
//  ContentView.swift
//  PokeProTeamBuilder
//
//  Created by Dylan Follis on 4/9/26.
//

import SwiftUI

struct ContentView: View {
    @State private var team: PokemonTeam
    var model: ContentViewModel
    var body: some View {
        // Navigation Tabs
        TabView {
            Tab("Team", systemImage: "list.clipboard") {
                ListView(team: $team)
            }

            Tab("Matchups", systemImage: "arrow.3.trianglepath") {
                TypeMatchupView(team: $team)

            }
        }
    }
    init(model: ContentViewModel) {

        self.model = model
        self.team = self.model.teams[0]
    }
}

#Preview {
    ContentView(model: ContentViewModel())
}
