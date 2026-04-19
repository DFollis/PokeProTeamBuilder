//
//  PokemonTeam.swift
//  Assignment2Poke
//
//  Created by Dylan Follis on 4/8/26.
//

struct PokemonTeam {
    var poke1: TeamMember?
    var poke2: TeamMember?
    var poke3: TeamMember?
    var poke4: TeamMember?
    var poke5: TeamMember?
    var poke6: TeamMember?

    /// Creates a list of pokemon Team Members that can be iterated over
    /// - Returns: List of TeamMembers
    func listofpokemon() -> [TeamMember?] {
        return [poke1, poke2, poke3, poke4, poke5, poke6]
    }
    mutating func removeTeamMember() {
        self.poke6 = nil
    }
}
