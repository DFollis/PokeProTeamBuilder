//
//  PokeAPI.swift
//  PokeProTeamBuilder
//
//  Created by Dylan Follis on 4/30/26.
//
import Foundation

enum PokeAPIServiceError: Error{
    case invalidURL
    case networkFailure
    case decodingError
    
}

struct PokeAPIService {
    let baseURL = "https://pokeapi.co/api/v2"
    func getPokemon(id: Int) async throws -> PokeAPIPokemon {
        let path: String = "/pokemon/\(id)/"
        guard let url = URL(string: baseURL + path) else {
            throw PokeAPIServiceError.invalidURL
        }
        
        do{
            let (data, _) = try await URLSession.shared.data(from: url)
            let decoder = JSONDecoder()
            decoder.keyDecodingStrategy = .convertFromSnakeCase
            let decodedPokemon = try decoder.decode(PokeAPIPokemon.self, from: data)
            return decodedPokemon
        } catch DecodingError.dataCorrupted(_){
            throw PokeAPIServiceError.decodingError
        } catch {
            print(error)
            throw PokeAPIServiceError.networkFailure
        }
    }
}
