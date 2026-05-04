//
//  TeamMember.swift
//  PokeProTeamBuilder
//
//  Created by Dylan Follis on 4/9/26.
//

import Foundation

struct TeamMember {
    let id: UUID = UUID()
    var pokemon: Pokemon
    var ballType: Pokeball? = .normal
    var heldItem: Item?
    var ability: Ability
    var move1: Move // pokemon need at least one move, other moves are optional
    var move2: Move?
    var move3: Move?
    var move4: Move?
}
