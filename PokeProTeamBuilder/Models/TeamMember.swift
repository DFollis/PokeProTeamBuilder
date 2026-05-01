//
//  TeamMember.swift
//  PokeProTeamBuilder
//
//  Created by Dylan Follis on 4/9/26.
//

import Foundation

struct TeamMember {
    let id: UUID = UUID()
    let pokemon: Pokemon
    let ballType: Pokeball? = .normal
    let heldItem: Item?
    let ability: PokemonAbility
    let move1: PokemonMove // pokemon need at least one move, other moves are optional
    let move2: PokemonMove?
    let move3: PokemonMove?
    let move4: PokemonMove?
}
