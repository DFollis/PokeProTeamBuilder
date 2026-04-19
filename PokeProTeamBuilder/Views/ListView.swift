//
//  ListView.swift
//  PokeProTeamBuilder
//
//  Created by Dylan Follis on 4/9/26.
//

import SwiftUI

struct ListView: View {
    @Binding var team: PokemonTeam
    var body: some View {
        NavigationStack {
            List {
                // Goes through the Team list and displays team members
                // had to use id: \.self because of a "Non-constant range" issue
                ForEach(0..<team.listofpokemon().count, id: \.self) { idx in
                    if let member = team.listofpokemon()[idx]{
                        NavigationLink(destination: DetailView(member: member).navigationTitle("Team Member Details").navigationBarTitleDisplayMode(.inline), label: {
                            TeamItemView(pokemon: member.pokemon)
                        })
                    }
                    
                }
                .onDelete(perform: delete)
            }
            .navigationTitle("Team")
            .navigationBarTitleDisplayMode(.large)
        }
    }
    func delete(at offsets: IndexSet){
        team.removeTeamMember()
    }
}

#Preview {
    struct Preview: View {
        @State var team: PokemonTeam = sampleData.Team
        var body: some View {
            ListView(team: $team)
        }
    }

    return Preview()
}
