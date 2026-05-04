//
//  Pokemon.swift
//  Assignment2Poke
//
//  Created by Dylan Follis on 4/8/26.
//
import Foundation
struct Pokemon {
    let pokeID: UUID
    let name: String
    let dexID: Int
    let weight: Int  // Hectogram
    let type1: Types
    let type2: Types?

    static func initfromapi(apiPokemon: PokeAPIPokemon) -> Pokemon {
        let type2: Types?
        if apiPokemon.types.count > 1 {
            type2 = Types(rawValue: apiPokemon.types[1].type.name)!
        } else {
            type2 = nil
        }

        return Pokemon(
            pokeID: UUID(),
            name: apiPokemon.name,
            dexID: apiPokemon.id,
            weight: apiPokemon.weight,
            type1: Types(rawValue: apiPokemon.types[0].type.name)!,
            type2: type2
        )
    }
}

extension Pokemon: Identifiable {
    var id: UUID {
        pokeID
    }
}
