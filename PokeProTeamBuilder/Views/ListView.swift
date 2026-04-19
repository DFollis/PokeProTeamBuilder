//
//  ListView.swift
//  PokeProTeamBuilder
//
//  Created by Dylan Follis on 4/9/26.
//

import SwiftUI

struct ListView: View {
    var body: some View {
        NavigationView {
            List{
                //Goes through the Team list and displays team members
                //had to use id: \.self because of a "Non-constant range" issue
                ForEach(0..<sampleData.Team.listofpokemon().count, id: \.self){ idx in
                    TeamItemView(pokemon: sampleData.Team.listofpokemon()[idx]?.pokemon)
                }
            }
            .navigationTitle("Team")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    ListView()
}
