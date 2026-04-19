//
//  PokemonTeam.swift
//  Assignment2Poke
//
//  Created by Dylan Follis on 4/8/26.
//

struct PokemonTeam {
    let poke1: TeamMember?
    let poke2: TeamMember?
    let poke3: TeamMember?
    let poke4: TeamMember?
    let poke5: TeamMember?
    let poke6: TeamMember?
    
    /// Creates a list of pokemon Team Members that can be iterated over
    /// - Returns: List of TeamMembers
    func listofpokemon() -> [TeamMember?] {
        return [poke1, poke2, poke3, poke4, poke5, poke6]
    }
}
