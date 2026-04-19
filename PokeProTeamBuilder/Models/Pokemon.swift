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
    let weight: Double  // Pounds
    let height: Int // Inches
    let type1: PokemonType
    let type2: PokemonType?
    var weightInKg: Double {
        return weight / 2.20462
    }
    var heightInCm: Double {
        return Double(height) * 2.54
    }
}

extension Pokemon: Identifiable {
    var id: UUID {
        pokeID
    }
}
