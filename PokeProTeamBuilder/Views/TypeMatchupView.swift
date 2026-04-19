//
//  TypeMatchupView.swift
//  PokeProTeamBuilder
//
//  Created by Dylan Follis on 4/10/26.
//

import SwiftUI

/// Creates an Array of Sets for the team's type matchups
/// - Parameter team: a PokemonTeam of Team Members
/// - Returns: And Array of Sets of Pokemon Types
func makeSets(team: PokemonTeam) -> [Set<PokemonType>] {
    var typeSet: [Set<PokemonType>] = []
    var weaknessSet: Set<PokemonType> = []
    var resistanceSet: Set<PokemonType> = []
    var immunitySet: Set<PokemonType> = []
    // loops through the team and adds their type matchups to the 3 different sets
    for member in team.listofpokemon() {
        if let m = member {
            weaknessSet.formUnion(typeWeakness[m.pokemon.type1]!)
            resistanceSet.formUnion(typeResistance[m.pokemon.type1]!)
            immunitySet.formUnion(typeImmunity[m.pokemon.type1]!)
            if let t2 = m.pokemon.type2 {
                weaknessSet.formUnion(typeWeakness[t2]!)
                resistanceSet.formUnion(typeResistance[t2]!)
                immunitySet.formUnion(typeImmunity[t2]!)
            }
        }
    }
    // adds the sets to the Array
    typeSet.append(weaknessSet)
    typeSet.append(resistanceSet)
    typeSet.append(immunitySet)

    return typeSet
}
struct TypeMatchupView: View {
    @Binding var team: PokemonTeam
    var body: some View {
        let typeSets = makeSets(team: team)
        ScrollView {
            VStack {
                HeaderView(text: "Type Matchups")
                MatchupInfoView(header: "Weaknesses", values: typeSets[0], background: Color(red: 255/255, green: 175/255, blue: 175/255))
                    .padding()
                MatchupInfoView(header: "Resistances", values: typeSets[1], background: Color(red: 175/255, green: 175/255, blue: 255/255))
                    .padding()
                MatchupInfoView(header: "Immunities", values: typeSets[2], background: Color(red: 175/255, green: 255/255, blue: 175/255))
                    .padding()
            }
        }
        .padding()
    }
}

#Preview {
    struct Preview: View {
        @State var team: PokemonTeam = sampleData.Team
        var body: some View {
            TypeMatchupView(team: $team)
        }
    }

    return Preview()
}
