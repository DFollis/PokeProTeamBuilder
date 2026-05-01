//
//  TeamItemViewModel.swift
//  PokeProTeamBuilder
//
//  Created by Dylan Follis on 4/30/26.
//
import SwiftUI

@MainActor
@Observable
class TeamItemViewModel {
    var pokemon: PokeAPIPokemon?
    var loadingState: LoadingState = .loading
    func getPokemon(id: Int) async {
        let service = PokeAPIService()
       
        do{
            pokemon = try await service.getPokemon(id: id)
            loadingState = .loaded
        } catch {
            loadingState = .error("Could not load pokemon")
        }
    }
}
