//
//  SampleData.swift
//  Assignment2Poke
//
//  Created by Dylan Follis on 4/8/26.
//
import Foundation
struct SampleData {
    let Pokemon: [Pokemon]
    var Team: PokemonTeam
    let Items: [Item]
}
// item data
private let sitrusBerry = Item(name: "Sitrus Berry", filename: "sitrus-berry")

// ability data
private let overgrow = PokemonAbility(name: "Overgrow")
private let blaze = PokemonAbility(name: "Blaze")
private let torrent = PokemonAbility(name: "Torrent")
private let shieldDust = PokemonAbility(name: "Shield Dust")
private let multitype = PokemonAbility(name: "Multitype")

// move data
private let tackle = PokemonMove(name: "Tackle")
private let growl = PokemonMove(name: "Growl")
private let leer = PokemonMove(name: "Leer")
private let sandAttack = PokemonMove(name: "Sand Attack")

// pokemon data
private let bulbasaur = Pokemon(pokeID: UUID(), name: "Bulbasaur", dexID: 1, weight: 15.2, height: 28, type1: .grass, type2: .poison)
private let charmander = Pokemon(pokeID: UUID(), name: "Charmander", dexID: 4, weight: 18.7, height: 24, type1: .fire, type2: nil)
private let squirtle = Pokemon(pokeID: UUID(), name: "Squirtle", dexID: 7, weight: 19.8, height: 20, type1: .water, type2: nil)
private let caterpie = Pokemon(pokeID: UUID(), name: "Caterpie", dexID: 10, weight: 6.4, height: 12, type1: .bug, type2: nil)
private let weedle = Pokemon(pokeID: UUID(), name: "Weedle", dexID: 13, weight: 7.1, height: 12, type1: .bug, type2: .poison)
private let arceus = Pokemon(pokeID: UUID(), name: "Arceus", dexID: 493, weight: 705.5, height: 126, type1: .normal, type2: nil)

// builds team members
private let poke1 = TeamMember(pokemon: bulbasaur, heldItem: sitrusBerry, ability: overgrow, move1: tackle, move2: growl, move3: leer, move4: sandAttack)
private let poke2 = TeamMember(pokemon: charmander, heldItem: sitrusBerry, ability: blaze, move1: tackle, move2: growl, move3: leer, move4: sandAttack)
private let poke3 = TeamMember(pokemon: squirtle, heldItem: sitrusBerry, ability: torrent, move1: tackle, move2: growl, move3: leer, move4: sandAttack)
private let poke4 = TeamMember(pokemon: caterpie, heldItem: sitrusBerry, ability: shieldDust, move1: tackle, move2: growl, move3: leer, move4: sandAttack)
private let poke5 = TeamMember(pokemon: weedle, heldItem: sitrusBerry, ability: shieldDust, move1: tackle, move2: growl, move3: leer, move4: sandAttack)
private let poke6 = TeamMember(pokemon: arceus, heldItem: sitrusBerry, ability: multitype, move1: tackle, move2: growl, move3: leer, move4: sandAttack)

// builds a team
private let team = PokemonTeam(
    teamName: "Test Name",
    members: [poke1, poke2, poke3, poke4, poke5, poke6])

let sampleData: SampleData = SampleData(Pokemon: [bulbasaur, charmander, squirtle, caterpie, weedle, arceus], Team: team, Items: [sitrusBerry])
