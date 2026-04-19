//
//  SampleData.swift
//  Assignment2Poke
//
//  Created by Dylan Follis on 4/8/26.
//
import Foundation
struct SampleData{
    let Pokemon: [Pokemon]
    let Team: PokemonTeam
    let Items: [Item]
}
//item data
fileprivate let sitrusBerry = Item(name: "Sitrus Berry", filename: "sitrus-berry")

//ability data
fileprivate let overgrow = PokemonAbility(name: "Overgrow")
fileprivate let blaze = PokemonAbility(name: "Blaze")
fileprivate let torrent = PokemonAbility(name: "Torrent")
fileprivate let shieldDust = PokemonAbility(name: "Shield Dust")
fileprivate let multitype = PokemonAbility(name: "Multitype")

//move data
fileprivate let tackle = PokemonMove(name: "Tackle")
fileprivate let growl = PokemonMove(name: "Growl")
fileprivate let leer = PokemonMove(name: "Leer")
fileprivate let sandAttack = PokemonMove(name: "Sand Attack")

//pokemon data
fileprivate let bulbasaur = Pokemon(pokeID: UUID(), name: "Bulbasaur", dexID: 1, weight: 15.2, height: 28, type1: .grass, type2: .poison)
fileprivate let charmander = Pokemon(pokeID: UUID(), name: "Charmander", dexID: 4, weight: 18.7, height: 24, type1: .fire, type2: nil)
fileprivate let squirtle = Pokemon(pokeID: UUID(), name: "Squirtle", dexID: 7, weight: 19.8, height: 20, type1: .water, type2: nil)
fileprivate let caterpie = Pokemon(pokeID: UUID(), name: "Caterpie", dexID: 10, weight: 6.4, height: 12, type1: .bug, type2: nil)
fileprivate let weedle = Pokemon(pokeID: UUID(), name: "Weedle", dexID: 13, weight: 7.1, height: 12, type1: .bug, type2: .poison)
fileprivate let arceus = Pokemon(pokeID: UUID(), name: "Arceus", dexID: 493, weight: 705.5, height: 126, type1: .normal, type2: nil)

//builds team members
fileprivate let poke1 = TeamMember(pokemon: bulbasaur, heldItem: sitrusBerry, ability: overgrow, move1: tackle, move2: growl, move3: leer, move4: sandAttack)
fileprivate let poke2 = TeamMember(pokemon: charmander, heldItem: sitrusBerry, ability: blaze, move1: tackle, move2: growl, move3: leer, move4: sandAttack)
fileprivate let poke3 = TeamMember(pokemon: squirtle, heldItem: sitrusBerry, ability: torrent, move1: tackle, move2: growl, move3: leer, move4: sandAttack)
fileprivate let poke4 = TeamMember(pokemon: caterpie, heldItem: sitrusBerry, ability: shieldDust, move1: tackle, move2: growl, move3: leer, move4: sandAttack)
fileprivate let poke5 = TeamMember(pokemon: weedle, heldItem: sitrusBerry, ability: shieldDust, move1: tackle, move2: growl, move3: leer, move4: sandAttack)
fileprivate let poke6 = TeamMember(pokemon: arceus, heldItem: sitrusBerry, ability: multitype, move1: tackle, move2: growl, move3: leer, move4: sandAttack)

//builds a team
fileprivate let team = PokemonTeam(poke1: poke1, poke2: poke2, poke3: poke3, poke4: poke4, poke5: poke5, poke6: poke6)

let sampleData: SampleData = SampleData(Pokemon: [bulbasaur, charmander, squirtle, caterpie, weedle, arceus], Team: team, Items: [sitrusBerry])

//sample data as an extension
//extension Item{
//    static let sampleData = [Item(name: "Sitrus Berry")]
//}
//extension Pokemon{
//    static let sampleData = [
//        Pokemon(PokeID: UUID(), name: "Bulbasaur", DexID: 1, Weight: 15.2, Height: 28, Type1: .grass, Type2: .poison, HeldItem: Sitrus_Berry),
//        Pokemon(PokeID: UUID(), name: "Charmander", DexID: 4, Weight: 18.7, Height: 24, Type1: .fire, Type2: nil, HeldItem: Sitrus_Berry),
//        Pokemon(PokeID: UUID(), name: "Squirtle", DexID: 7, Weight: 19.8, Height: 20, Type1: .water, Type2: nil, HeldItem: nil),
//        Pokemon(PokeID: UUID(), name: "Caterpie", DexID: 10, Weight: 6.4, Height: 12, Type1: .bug, Type2: nil, HeldItem: nil),
//        Pokemon(PokeID: UUID(), name: "Weedle", DexID: 13, Weight: 7.1, Height: 12, Type1: .bug, Type2: .poison, HeldItem: Sitrus_Berry),
//        Pokemon(PokeID: UUID(), name: "Arceus", DexID: 493, Weight: 705.5, Height: 126, Type1: .normal, Type2: nil, HeldItem: Sitrus_Berry)
//    ]
//}
//extension PokemonTeam{
//    static let sampleData = [PokemonTeam(Poke1: Bulbasaur, Poke2: Charmander, Poke3: Squirtle, Poke4: Caterpie, Poke5: Weedle, Poke6: Arceus)]
//}
