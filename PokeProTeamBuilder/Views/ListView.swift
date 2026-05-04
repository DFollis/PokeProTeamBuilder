//
//  ListView.swift
//  PokeProTeamBuilder
//
//  Created by Dylan Follis on 4/9/26.
//

import SwiftUI

struct ListView: View {
    @Binding var team: Team
    @State private var isShowingSheet: Bool = false
    let onRefresh: (() async -> Void)?
    var body: some View {
        NavigationStack {
            List {
                // Goes through the Team list and displays team members
                // had to use id: \.self because of a "Non-constant range" issue
                ForEach(0..<team.members.count, id: \.self) { idx in
                    makeRow(idx: idx)
              }
                .onDelete(perform: delete)

            }
//            .refreshable {
//                if let refresh = onRefresh {
//                    await refresh()
//                }
//            }
            .navigationTitle("Team")
            .navigationBarTitleDisplayMode(.large)
            .navigationBarItems(trailing: Button(action: search) {
                Image(systemName: "magnifyingglass.circle")
            }
                .sheet(isPresented: $isShowingSheet) {
                    FormView(cancelFunc: {isShowingSheet.toggle()}) // toggles the bool, allowing the sheet to open and close
                }
            )

        }
    }

    /// Makes rows of TeamMembers for the List View
    /// - Parameter idx: and Int of the index of the team to get the members
    /// - Returns: A TeamItemView for each member of the team
    @ViewBuilder func makeRow(idx: Int) -> some View {
        NavigationLink(
            destination: DetailView(
                member: team.members[idx],
                deleteMember: {team.deleteTeamMember(member: team.members[idx])})
            .navigationTitle("Team Member Details")
            .navigationBarTitleDisplayMode(.inline),
            label: {
                TeamItemView(pokemon: team.members[idx].pokemon)
            })
    }
    /// Deletes a TeamMember at the index
    /// - Parameter idx: and IndexSet of the TeamMember
    func delete(_ idx: IndexSet) {
        team.deleteTeamMember(atOffSets: idx)
    }
    /// Toggles the search sheet when pressed
    func search() {
        isShowingSheet.toggle()
    }
}

#Preview {
    struct Preview: View {
        @State var team: Team = sampleData.Team
        var body: some View {
            ListView(team: $team, onRefresh: nil)
        }
    }

    return Preview()
}
