//
//  ContentView.swift
//  PokeProTeamBuilder
//
//  Created by Dylan Follis on 4/9/26.
//

import SwiftUI

struct ContentView: View {

    @State var model: ContentViewModel
    private let teamIdx: Int = 0
    var body: some View {
        // Navigation Tabs
        ZStack {
            if model.isloading == .loaded {
                TabView {
                    Tab("Team", systemImage: "list.clipboard") {
                        ListView(
                            team: $model.teams[teamIdx],
                            onRefresh: nil
                        )
                        .refreshable {
                            print("random bs")
                        }
                    }

                    Tab("Matchups", systemImage: "arrow.3.trianglepath") {
                        TypeMatchupView(team: $model.teams[teamIdx])

                    }
                }
            } else if model.isloading == .loading {
                ProgressView()
            } else {
                if case .error(let error) = model.isloading {
                    List {
                        Text(error)
                    }
                }
            }

        }
        .task {
            do {
                try await model.fetchTeam(teamIdx: teamIdx)
            } catch {}
        }

    }

    init(model: ContentViewModel) {

        self.model = model
    }
}

#Preview {
    ContentView(model: ContentViewModel())
}
