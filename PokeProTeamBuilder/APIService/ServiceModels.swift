//
//  ServiceModels.swift
//  PokeProTeamBuilder
//
//  Created by Dylan Follis on 4/30/26.
//

struct PokeAPIPokemon: Decodable {
    let id: Int
    let name: String
    let sprites: PokeAPISprites
    let types: [PokeAPITypeContainer]
    let weight: Int
}

struct PokeAPISprites: Decodable {
    let frontDefault: String
}

struct PokeAPIType: Decodable {
    let name: String
}

struct PokeAPITypeContainer: Decodable {
    let slot: Int
    let type: PokeAPIType
}
