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

        TabView {
            Tab("Team", systemImage: "list.clipboard") {
                ListView(team: $team)
            }

            Tab("Matchups", systemImage: "arrow.3.trianglepath") {
                TypeMatchupView(team: $team)

            }
            Tab(role: .search) {
                FormView()
            }
        }
    }
    init(model: ContentViewModel) {
        
        self.model = model
        self.team = self.model.data.Team
    }
}

#Preview {
    ContentView(model: ContentViewModel())
}
